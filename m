From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.6.0 -> 9.6.1
Date: Wed, 04 Jun 2025 07:18:57 +0000
Message-ID: <413351.c2938898760@nixpkgs.nixlore.dev>
In-Reply-To: <413351@nixpkgs.nixlore.dev>
References: <413351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413351#issuecomment-2938898760
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`otb` build error:

```
[ 34%] Linking CXX executable ../../../bin/OTBLabellingHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBMathParserHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBContrastHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBImageManipulationHeaderTest2
make[2]: *** [Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/build.make:83: Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/test/OTBMosaicHeaderTest1.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:11804: Modules/Core/Mosaic/CMakeFiles/OTBMosaicHeaderTest1.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 34%] Built target OTBMathParserHeaderTest1
[ 34%] Built target OTBLabellingHeaderTest1
[ 34%] Built target OTBContrastHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBLabelMapHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBSARCalibrationHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBDEMHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBOpticalCalibration.so
[ 34%] Built target OTBImageManipulationHeaderTest2
[ 34%] Built target OTBOpticalCalibration
[ 34%] Linking CXX executable ../../../bin/OTBImageManipulationHeaderTest1
[ 34%] Built target OTBLabelMapHeaderTest1
[ 34%] Built target OTBSARCalibrationHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBDempsterShaferHeaderTest1
[ 34%] Built target OTBDEMHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBConversionHeaderTest1
[ 34%] Built target OTBImageManipulationHeaderTest1
[ 34%] Built target OTBDempsterShaferHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBCornerHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBVectorDataManipulationHeaderTest1
[ 34%] Built target OTBConversionHeaderTest1
[ 34%] Built target OTBCornerHeaderTest1
[ 34%] Built target OTBVectorDataManipulationHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBProjection.so
[ 34%] Built target OTBProjection
[ 35%] Linking CXX shared library ../../../../../lib/libOTBImageIO.so
[ 35%] Built target OTBImageIO
make: *** [Makefile:166: all] Error 2
```

The same build error occurs in current master branch which means it is not cause by this PR.
