From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 08 May 2024 19:23:18 +0000
Message-ID: <306457.rc1594526394@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1593343261@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1593343261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1594526394
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -322,6 +322,20 @@ in
>                  description = "Disable external SSH feature.";
>                };
>  
> +              START_SSH_SERVER = mkOption {
> +                type = types.bool;
> +                default = false;

Yup, forgot to run a test build of the manual. Just resolved that error.
