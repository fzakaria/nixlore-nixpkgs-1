From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylibfdt: Use the correct Python for tests
Date: Sun, 07 Sep 2025 10:02:21 +0000
Message-ID: <423299.rc2328606198@nixpkgs.nixlore.dev>
In-Reply-To: <423299.rc2217766030@nixpkgs.nixlore.dev>
References: <423299@nixpkgs.nixlore.dev> <423299.rc2217766030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423299#discussion_r2328606198
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/dgibson/dtc/commit/ce1d8588880aecd7af264e422a16a8b33617cef7.patch";
>        hash = "sha256-t1CxKnbCXUArtVcniAIdNvahOGXPbYhPCZiTynGLvfo=";
>      })
> +    # Make Meson use our Python version, not the one it was built with itself
> +    ./python-path.patch

Thanks, done!
