From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Sun, 18 Aug 2024 15:50:24 +0000
Message-ID: <324018.rc1721007189@nixpkgs.nixlore.dev>
In-Reply-To: <324018.patch.7f83e6f787d2@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev> <324018.patch.7f83e6f787d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1721007189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  lib,
> +  libsForQt5,
> +  makeBinaryWrapper,
> +  python3Packages,
> +  stdenv,
> +}:
> +stdenv.mkDerivation {
> +  inherit (python3Packages.gepetto-viewer-unwrapped) pname version meta;

I don't understand why we don't combine this and the unwrapped package
