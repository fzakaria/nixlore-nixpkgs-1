From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.4.5 -> 0.5.1
Date: Mon, 19 Aug 2024 14:40:22 +0000
Message-ID: <335795.rc1721904819@nixpkgs.nixlore.dev>
In-Reply-To: <335795.rc1721872552@nixpkgs.nixlore.dev>
References: <335795@nixpkgs.nixlore.dev> <335795.rc1721872552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335795#discussion_r1721904819
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -22,12 +22,12 @@
>  
>  let
>    pname = "treedome";
> -  version = "0.4.5";
> +  version = "0.5.1";
>  
>    src = fetchgit {

sure, could change it to fetchFromGitea
