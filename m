From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker: update version, add maintainer
Date: Sun, 05 Nov 2023 22:55:27 +0000
Message-ID: <265742.rc1382666385@nixpkgs.nixlore.dev>
In-Reply-To: <265742.patch.82547fe7d4fc@nixpkgs.nixlore.dev>
References: <265742@nixpkgs.nixlore.dev> <265742.patch.82547fe7d4fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265742#discussion_r1382666385
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gridtracker/default.nix b/pkgs/applications/radio/gridtracker/default.nix
> @@ -1,14 +1,20 @@
> [...]
> +  nwjs,
> +  wrapGAppsHook
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "gridtracker";
> -  version = "1.23.0402";
> +  version = "1.23.1019";

there is an existing pull request for this version at https://github.com/NixOS/nixpkgs/pull/261122
