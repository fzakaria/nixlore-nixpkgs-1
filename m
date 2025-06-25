From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Wed, 25 Jun 2025 12:00:32 +0000
Message-ID: <418779.rc2166544769@nixpkgs.nixlore.dev>
In-Reply-To: <418779@nixpkgs.nixlore.dev>
References: <418779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779#discussion_r2166544769
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrender/default.nix b/pkgs/development/python-modules/pyrender/default.nix
> @@ -98,6 +98,7 @@ buildPythonPackage rec {
>      homepage = "https://pyrender.readthedocs.io/en/latest/";
>      description = "Easy-to-use glTF 2.0-compliant OpenGL renderer for visualization of 3D scenes";
>      license = licenses.mit;
> +    broken = stdenv.isDarwin;

Should we mention this change in the pull request title?
