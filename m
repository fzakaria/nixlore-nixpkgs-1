From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Tue, 13 May 2025 16:21:24 +0000
Message-ID: <406531.rc2087206308@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2086679032@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2086679032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2087206308
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/tests/flags.nix b/pkgs/development/cuda-modules/tests/flags.nix
> @@ -0,0 +1,78 @@
> [...]
> +      ];
> +
> +      realArchs = [
> +        "sm_75"
> +        "sm_86"
> +      ];
> +
> +      virtualArchs = [

Since `architecture` becomes `arch`, the plural `architectures` should become `archs`.
