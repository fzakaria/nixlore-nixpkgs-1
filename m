From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Wed, 26 Mar 2025 12:11:08 +0000
Message-ID: <388138.rc2014012802@nixpkgs.nixlore.dev>
In-Reply-To: <388138.rc2011028436@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev> <388138.rc2011028436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138#discussion_r2014012802
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beanhub-import/package.nix b/pkgs/by-name/be/beanhub-import/package.nix
> @@ -1,36 +1,28 @@
> [...]
> -  pydantic,
> -  pytz,
> -  pyyaml,
> +  python3,
>  }:
>  
> -buildPythonPackage rec {
> +python3.pkgs.buildPythonPackage rec {

> Are they different?

The derivation/resulting store path is the same, but some extra attributes will differ which determine how it gets added to your environment.
