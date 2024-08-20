From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.4.5 -> 0.5.1
Date: Tue, 20 Aug 2024 10:18:48 +0000
Message-ID: <335795.rc1723070944@nixpkgs.nixlore.dev>
In-Reply-To: <335795.rc1721872552@nixpkgs.nixlore.dev>
References: <335795@nixpkgs.nixlore.dev> <335795.rc1721872552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335795#discussion_r1723070944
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

welp, gotta use the regular fetchgit, because the gitea fetch doesn't support lfs yet :(
