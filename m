From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sat, 27 Apr 2024 15:32:05 +0000
Message-ID: <307132.rc1581847659@nixpkgs.nixlore.dev>
In-Reply-To: <307132.rc1581754428@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev> <307132.rc1581754428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1581847659
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -666,6 +667,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      vtune = 327;

No. I've removed this.
