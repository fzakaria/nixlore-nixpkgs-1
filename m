From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: enable VNL_CONFIG_LEGACY_METHODS
Date: Fri, 06 Jun 2025 09:26:02 +0000
Message-ID: <414430.c2948642264@nixpkgs.nixlore.dev>
In-Reply-To: <414430@nixpkgs.nixlore.dev>
References: <414430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414430#issuecomment-2948642264
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 414430 --package otb` Commit: `40335a1cdc903e210cc29c5518d84e94927f4102`
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * otb
> 
> Error logs: `x86_64-linux`
> otb
> [ 34%] Linking CXX executable ../../../bin/OTBImageManipulationHeaderTest2
> [ 34%] Built target OTBSARCalibrationHeaderTest1
> [ 34%] Built target OTBLabelMapHeaderTest1
> [ 34%] Linking CXX executable ../../../bin/OTBDempsterShaferHeaderTest1
> [ 34%] Built target OTBImageManipulationHeaderTest2
> [ 34%] Built target OTBDEMHeaderTest1
> [ 34%] Linking CXX executable ../../../bin/OTBConversionHeaderTest1
> [ 34%] Linking CXX shared library ../../../../lib/libOTBOpticalCalibration.so
> [ 34%] Built target OTBDempsterShaferHeaderTest1
> [ 34%] Linking CXX executable ../../../../bin/OTBCornerHeaderTest1
> [ 34%] Linking CXX executable ../../../bin/OTBVectorDataManipulationHeaderTest1
> [ 34%] Built target OTBConversionHeaderTest1
> [ 34%] Built target OTBOpticalCalibration
> [ 34%] Built target OTBCornerHeaderTest1
> [ 34%] Built target OTBVectorDataManipulationHeaderTest1
> [ 34%] Linking CXX shared library ../../../../lib/libOTBProjection.so
> [ 34%] Built target OTBProjection
> [ 35%] Linking CXX shared library ../../../../../lib/libOTBImageIO.so
> [ 35%] Built target OTBImageIO
> make: *** [Makefile:166: all] Error 2

@qbisi  Can you add the complete log ?
