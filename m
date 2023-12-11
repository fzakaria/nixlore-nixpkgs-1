From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: init at unstable-2023-12-08
Date: Mon, 11 Dec 2023 11:22:39 +0000
Message-ID: <273386.rc1422327025@nixpkgs.nixlore.dev>
In-Reply-To: <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
References: <273386@nixpkgs.nixlore.dev> <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273386#discussion_r1422327025
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
