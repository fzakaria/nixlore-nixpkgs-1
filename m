From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 03:00:43 +0000
Message-ID: <289108.c1947684370@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947684370
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Samasaur1 are you sure `darwin.apple_sdk.frameworks.MetalPerformanceShaders` is a real and required package? ofborg found that it doesn't exist, and when i tried installing the framework files, the package attribute didn't exist for x86_64-linux, while the `darwin.apple_sdk.frameworks.Accelerate` package existed and built.

@abysssol it was required for me when the dependencies were in `nativeBuildInputs`. I'll try removing them and rebuilding
