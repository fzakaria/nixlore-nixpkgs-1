From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Mon, 30 Dec 2024 11:47:43 +0000
Message-ID: <369242.rc1899490542@nixpkgs.nixlore.dev>
In-Reply-To: <369242.rc1899204372@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev> <369242.rc1899204372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#discussion_r1899490542
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -59,6 +59,7 @@ runTest (
>  
>            services.nextcloud = {
>              enable = true;
> +            config.dbtype = "sqlite";

That sounds good to me.
