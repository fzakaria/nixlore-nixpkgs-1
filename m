From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: add patch making the dbus optional
Date: Sat, 12 Jul 2025 10:53:51 +0000
Message-ID: <424119.rc2202510024@nixpkgs.nixlore.dev>
In-Reply-To: <424119.patch.82d9e2d84551@nixpkgs.nixlore.dev>
References: <424119@nixpkgs.nixlore.dev> <424119.patch.82d9e2d84551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424119#discussion_r2202510024
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -113,6 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://gitlab.gnome.org/GNOME/tinysparql/-/commit/31b5a793cd40cdce032e0f7d7c3ef7841c6e3691.patch?full_index=1";

[nit] Would be nice to set `name` to something indicating what this does.
