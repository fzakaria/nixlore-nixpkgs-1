From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] assimp: 5.4.3 -> 6.0.2, modernize
Date: Fri, 04 Jul 2025 10:17:07 +0000
Message-ID: <422357.c3035379461@nixpkgs.nixlore.dev>
In-Reply-To: <422357@nixpkgs.nixlore.dev>
References: <422357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422357#issuecomment-3035379461
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422357 --package pkgsi686Linux.assimp`
Commit: `af950e82caf8e25e9854ed221ab3e2d0b670384d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- pkgsi686Linux.assimp
- pkgsi686Linux.assimp.dev (pkgsi686Linux.assimp.dev.dev, pkgsi686Linux.assimp.dev.lib)
- pkgsi686Linux.assimp.lib (pkgsi686Linux.assimp.lib.dev, pkgsi686Linux.assimp.lib.lib)

---

Error logs: `x86_64-linux`

pkgsi686Linux.assimp
<pre>[  FAILED  ] AssimpAPITest_aiMatrix3x3.aiMatrix3FromToTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4FromScalingQuaternionPositionTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4InverseTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4DeterminantTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiDecomposeMatrixTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4DecomposeIntoScalingAxisAnglePositionTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4DecomposeNoScalingTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4FromToTest
[  FAILED  ] AssimpAPITest_aiQuaternion.aiCreateQuaternionFromMatrixTest
[  FAILED  ] AssimpAPITest_aiVector2D.aiVector2AddTest
[  FAILED  ] AssimpAPITest_aiVector2D.aiVector2SubtractTest
[  FAILED  ] AssimpAPITest_aiVector2D.aiVector2DivideByScalarTest
[  FAILED  ] AssimpAPITest_aiVector3D.aiVector3AddTest
[  FAILED  ] AssimpAPITest_aiVector3D.aiVector3SubtractTest
[  FAILED  ] AssimpAPITest_aiVector3D.aiVector3SymMulTest
[  FAILED  ] AssimpAPITest_aiVector3D.aiVector3CrossProductTest
[  FAILED  ] AssimpAPITest_aiVector3D.aiTransformVecByMatrix3Test
[  FAILED  ] AssimpAPITest_aiVector3D.aiTransformVecByMatrix4Test

22 FAILED TESTS</pre>
