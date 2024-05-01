From: "tbleiker" <tbleiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] znapzend: add --mailErrorSummaryTo
Date: Wed, 01 May 2024 07:49:57 +0000
Message-ID: <305386.rc1585987288@nixpkgs.nixlore.dev>
In-Reply-To: <305386.rc1583590100@nixpkgs.nixlore.dev>
References: <305386@nixpkgs.nixlore.dev> <305386.rc1583590100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305386#discussion_r1585987288
X-GitHub-Login: tbleiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -315,6 +315,14 @@ in
>          '';
>        };
>  
> +      mailErrorSummaryTo = mkOption {
> +        type = str;
> +        default = "";
> +        description = lib.mdDoc ''

There's another pending pull request for znapzend which adds 'lib.mdDoc' to all description tags. However, it's a realy old one... So I rather stick to the way it's currently done 😄
