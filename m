From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.podman: 5.0.0 -> 5.2.0
Date: Mon, 05 Aug 2024 20:06:41 +0000
Message-ID: <332417.rc1704579804@nixpkgs.nixlore.dev>
In-Reply-To: <332417.patch.20fdfc2fba9c@nixpkgs.nixlore.dev>
References: <332417@nixpkgs.nixlore.dev> <332417.patch.20fdfc2fba9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332417#discussion_r1704579804
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
> @@ -25,12 +25,12 @@ buildPythonPackage rec {
> [...]
> +    hash = "sha256-2NsF00jaW2wl99sTxTQ5xJkqNOYh9RaecmBMcWP3TI8=";
>    };
>  
>    build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      pyxdg

No longer depends on `pyxdg`
