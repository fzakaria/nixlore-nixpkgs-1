From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 16 Jan 2024 22:54:24 +0000
Message-ID: <279927.c1894650726@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1894650726
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error i'm getting for openturns I assume the other packages are similar,  I'll have a proper look tomorrow. 
 ```openturns> CMake Error at /nix/store/llmknxnpvhr6h6cwzla5f8mlsfwh3xpx-dlib-19.24.2/lib/cmake/dlib/dlib.cmake:55 (set_target_properties):
openturns>   The link interface of target "dlib::dlib" contains:
openturns>     CUDA::cublas
openturns>   but the target was not found.  Possible reasons include:
openturns>     * There is a typo in the target name.
openturns>     * A find_package call is missing for an IMPORTED target.
openturns>     * An ALIAS target is missing.
openturns> Call Stack (most recent call first):
openturns>   /nix/store/llmknxnpvhr6h6cwzla5f8mlsfwh3xpx-dlib-19.24.2/lib/cmake/dlib/dlibConfig.cmake:21 (include)
openturns>   CMakeLists.txt:331 (find_package)```
