From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:05:21 +0000
Message-ID: <406740.rc2125085796@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124055429@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124055429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125085796
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
> @@ -33,44 +33,6 @@
> [...]
> -    `maxCudaMajorMinorVersion`
> -
> -    : The maximum (exclusive) CUDA version that supports this capability.
> -      `null` means there is no maximum.
> -
> -    `dontDefaultAfterCudaMajorMinorVersion`
> -
> -    : The CUDA version after which to exclude this capability from the list of default capabilities we build.

Yes, pretty much
