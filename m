From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Tue, 09 Apr 2024 12:46:39 +0000
Message-ID: <302570.rc1557574272@nixpkgs.nixlore.dev>
In-Reply-To: <302570.r1988947154@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.r1988947154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1557574272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      jotta-cli = 327;

Please explain why we cannot auto allocate a user id.
