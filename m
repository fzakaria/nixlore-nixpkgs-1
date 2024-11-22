From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 15:18:43 +0000
Message-ID: <357830.rc1854081428@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1853769770@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1853769770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1854081428
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +        "${cfg.settings.storage.root}/resources"."d" = {
> +          inherit (cfg) user group;
> +          mode = "0750";
> +        };
> +        "${cfg.settings.storage.root}/snapshots"."d" = {
> +          inherit (cfg) user group;
> +          mode = "0750";
> +        };

I thought it was necessary to specify the mode, but the program will handle the permissions as you said.
