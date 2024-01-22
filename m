From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: 0.8.4 -> 0.8.6
Date: Mon, 22 Jan 2024 11:25:09 +0000
Message-ID: <282838.rc1461723133@nixpkgs.nixlore.dev>
In-Reply-To: <282838.patch.91ea2e05abf7@nixpkgs.nixlore.dev>
References: <282838@nixpkgs.nixlore.dev> <282838.patch.91ea2e05abf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282838#discussion_r1461723133
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -13,13 +13,13 @@
>  
>  buildNpmPackage rec {
>    pname = "homepage-dashboard";
> -  version = "0.8.4";
> +  version = "0.8.6";

sorry I wasn't clear enough, commit message upgrades from 0.8.3 not 0.8.4
