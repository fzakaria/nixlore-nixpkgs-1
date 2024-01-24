From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: unstable-2023-06-30 -> 0-unstable-2024-01-20
Date: Wed, 24 Jan 2024 07:50:44 +0000
Message-ID: <283388.rc1464466913@nixpkgs.nixlore.dev>
In-Reply-To: <283388.patch.67784232106e@nixpkgs.nixlore.dev>
References: <283388@nixpkgs.nixlore.dev> <283388.patch.67784232106e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283388#discussion_r1464466913
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sway-contrib/default.nix b/pkgs/applications/misc/sway-contrib/default.nix
> @@ -15,12 +15,12 @@
>  }:
>  
>  let
> -  version = "unstable-2023-06-30";
> +  version = "unstable-2024-01-20";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

correct version should be `0-unstable-2024-01-20`
