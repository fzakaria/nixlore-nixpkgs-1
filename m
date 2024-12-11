From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmony-music: init at 1.10.31
Date: Wed, 11 Dec 2024 17:55:18 +0000
Message-ID: <360298.rc1880659385@nixpkgs.nixlore.dev>
In-Reply-To: <360298.patch.9896cf5b2a92@nixpkgs.nixlore.dev>
References: <360298@nixpkgs.nixlore.dev> <360298.patch.9896cf5b2a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360298#discussion_r1880659385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/audiotags/default.nix b/pkgs/development/compilers/dart/package-source-builders/audiotags/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      cp ${cargoLock.lockFile} Cargo.lock
> +    '';
> +
> +    sourceRoot = "${src.name}/rust";
> +
> +    cargoLock =
> +      {
> +        _1_4_1.lockFile = ./Cargo-1.4.1.lock;

Please use cargoVendor instead
