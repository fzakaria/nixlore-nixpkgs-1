From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Thu, 20 Jun 2024 14:10:42 +0000
Message-ID: <321237.rc1647653048@nixpkgs.nixlore.dev>
In-Reply-To: <321237.patch.754618f7bdf7@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev> <321237.patch.754618f7bdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#discussion_r1647653048
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -78,6 +78,54 @@ let
>          Defines whether hourly snapshots should be created.
>        '';
>      };
> +
> +    TIMELINE_LIMIT_HOURLY = mkOption {

The format for NixOS modules is: `timelineLimitHourly`
