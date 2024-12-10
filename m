From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu_top: 0.9.2 -> 0.10.0
Date: Tue, 10 Dec 2024 15:54:58 +0000
Message-ID: <363569.rc1878363583@nixpkgs.nixlore.dev>
In-Reply-To: <363569.patch.7c55714c64b2@nixpkgs.nixlore.dev>
References: <363569@nixpkgs.nixlore.dev> <363569.patch.7c55714c64b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363569#discussion_r1878363583
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
> @@ -16,19 +16,19 @@
> [...]
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> -      "libdrm_amdgpu_sys-0.7.5" = "sha256-IkA1kJggkaSWzdDBHpNjU8WZr6wpSQWohERiHWQS2UY=";
> +      "libdrm_amdgpu_sys-0.7.6" = "sha256-xf1tQYct5SlRAavW9dHkcCQa4zBehD2XJ4jUE7lblPc=";
>      };
>    };

Please use `fetchCargoVendor` so we don't have to vendor the lock file.
