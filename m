From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotemplate: 3.9.2 -> 3.10.1
Date: Mon, 18 Nov 2024 21:47:23 +0000
Message-ID: <356248.rc1847319776@nixpkgs.nixlore.dev>
In-Reply-To: <356248.rc1847001811@nixpkgs.nixlore.dev>
References: <356248@nixpkgs.nixlore.dev> <356248.rc1847001811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356248#discussion_r1847319776
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotemplate/package.nix b/pkgs/by-name/go/gotemplate/package.nix
> @@ -2,16 +2,16 @@
> [...]
>  buildGo123Module rec {
>    pname = "gotemplate";
> -  version = "3.9.2";
> +  version = "3.10.1";
>  
>    src = fetchFromGitHub {
>      owner = "coveooss";
>      repo = pname;

You are definitely right. I don't often take the time to see if the author is experienced or not.
In this case, we tend to discourage the use of `pname` in `src` because if someone would rename the package it would break the source fetching.
It is not a big deal but it is still good to do.
