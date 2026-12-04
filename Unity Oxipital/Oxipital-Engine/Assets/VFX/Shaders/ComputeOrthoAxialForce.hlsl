#ifndef COMPUTE_ORTHO_AXIAL_FORCE_H
#define COMPUTE_ORTHO_AXIAL_FORCE_H

#include "VFXHelper.hlsl"

float3 ComputeOrthoAxialForce(in float3 pos, in float3 rotation, in float3 center, in float axialFactor, in float normalizedRadius, in float clockwise)
{
    // ortho Axial force is rotating around axis
    // F = Intensity / pow(( R + 1 ),axialFactor)

	float3 orthoAxialForce = float3(0.0,0.0,0.0);	
    float3 zAxis = ComputeForwardVectorFromRotation(rotation);
    float3 axialDepthVector = ClosestPointOnALine(pos, zAxis, center);
    float3 orthoAxialDepthVector = cross(VFXSafeNormalize(zAxis), VFXSafeNormalize(axialDepthVector)) * clockwise * -1;
    float axialZDistance = length(axialDepthVector) / max(abs(normalizedRadius), 1e-6f);

    orthoAxialForce = (1 / pow(axialZDistance + 1, abs(axialFactor))) * VFXSafeNormalize(orthoAxialDepthVector);
	
    // Total force contribution from this center
    return orthoAxialForce;
}
#endif // COMPUTE_ORTHO_AXIAL_FORCE_H
