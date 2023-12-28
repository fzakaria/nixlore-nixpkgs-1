From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cupsd: allow cups package override
Date: Thu, 28 Dec 2023 16:59:04 +0000
Message-ID: <274807.rc1437784426@nixpkgs.nixlore.dev>
In-Reply-To: <274807.rc1429085917@nixpkgs.nixlore.dev>
References: <274807@nixpkgs.nixlore.dev> <274807.rc1429085917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274807#discussion_r1437784426
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -140,6 +141,8 @@ in
>          '';
>        };
>  
> +      cups.package = lib.mkPackageOption pkgs "cups" {};

done!
