From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: rename pname to trigger rebuild
Date: Mon, 02 Jun 2025 09:36:04 +0000
Message-ID: <413040.c2929695380@nixpkgs.nixlore.dev>
In-Reply-To: <413040@nixpkgs.nixlore.dev>
References: <413040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413040#issuecomment-2929695380
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413040`
Commit: `f210a448aace877ae4af13edad26306449da8182`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- otb
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

---

Error logs: `x86_64-linux`

otb
<pre>[ 34%] Linking CXX executable ../../../bin/OTBDEMHeaderTest1
[ 34%] Built target OTBImageManipulationHeaderTest2
[ 34%] Built target OTBLabelMapHeaderTest1
[ 34%] Built target OTBSARCalibrationHeaderTest1
[ 34%] Built target OTBDEMHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBDempsterShaferHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBOpticalCalibration.so
[ 34%] Linking CXX executable ../../../bin/OTBConversionHeaderTest1
[ 34%] Built target OTBOpticalCalibration
[ 34%] Built target OTBDempsterShaferHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBVectorDataManipulationHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBCornerHeaderTest1
[ 34%] Built target OTBConversionHeaderTest1
[ 34%] Built target OTBVectorDataManipulationHeaderTest1
[ 34%] Built target OTBCornerHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBProjection.so
[ 34%] Built target OTBProjection
[ 35%] Linking CXX shared library ../../../../../lib/libOTBImageIO.so
[ 35%] Built target OTBImageIO
make: *** [Makefile:166: all] Error 2</pre>
