From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt-websocket: 0.15.5 -> 0.16.0
Date: Wed, 02 Jul 2025 22:51:27 +0000
Message-ID: <415782.rc2181108706@nixpkgs.nixlore.dev>
In-Reply-To: <415782.rc2181086790@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev> <415782.rc2181086790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782#discussion_r2181108706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
> @@ -13,6 +14,18 @@
>    jupyter-collaboration,
>  }:
>  
> +let
> +  # pycrdt-websocket got breaking changes in 0.16.0 which break this package.
> +  pycrdt-websocket' = pycrdt-websocket.overridePythonAttrs (rec {

Yes makes sense! I'll mark this one as a draft.
