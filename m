From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Fri, 05 Apr 2024 12:19:16 +0000
Message-ID: <301780.c2039654264@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2039654264
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/534ff282fc62dddb26aaa16ae34e3ba8ac045b2d/pkgs/by-name/lo/local-ai/package.nix#L72

The deprecated `cudaPackages.cudatoolkit` shouldn't be mixed with the splayed cuda packages like `cuda_cudart`
