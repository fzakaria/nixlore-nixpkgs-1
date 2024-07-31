From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: unstable-2023-10-05 -> 0.12.0
Date: Wed, 31 Jul 2024 11:29:19 +0000
Message-ID: <331219.rc1698352691@nixpkgs.nixlore.dev>
In-Reply-To: <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
References: <331219@nixpkgs.nixlore.dev> <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331219#discussion_r1698352691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
> @@ -4,14 +4,14 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "gtimelog";
> -  version = "unstable-2023-10-05";
> +  version = "0.12.0";
>    format = "setuptools";

While we are at it, can we change this to pyproject = true?
