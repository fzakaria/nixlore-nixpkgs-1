From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Fri, 20 Dec 2024 08:25:47 +0000
Message-ID: <347818.rc1893622561@nixpkgs.nixlore.dev>
In-Reply-To: <347818.patch.26553428ce61@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev> <347818.patch.26553428ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#discussion_r1893622561
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/bonsaid.nix b/nixos/modules/services/desktops/bonsaid.nix
> @@ -0,0 +1,169 @@
> [...]
> +      visible = "shallow";
> +    };
> +  };
> +  cfg = config.services.bonsaid;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.colinsane ];
> +  meta.buildDocsInSandbox = false;

This shouldn't be needed anymore?
