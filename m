From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Wed, 28 May 2025 17:05:44 +0000
Message-ID: <411771.rc2112374398@nixpkgs.nixlore.dev>
In-Reply-To: <411771@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2112374398
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -358,6 +358,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      perses = 327;

> Use of static ids is deprecated within NixOS. Dynamic allocation is required, barring special circumstacnes. Please check if the service is applicable for systemd's DynamicUser option and does not need a uid/gid allocation at all.  Systemd can also change ownership of service directories using the RuntimeDirectory/StateDirectory options.
