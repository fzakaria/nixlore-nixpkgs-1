From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Fri, 31 May 2024 20:42:07 +0000
Message-ID: <316248.rc1622933270@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.f66cb82fef9d@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.f66cb82fef9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1622933270
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -0,0 +1,89 @@
> +{ config
> +, lib
> +, pkgs
> +, ...

I think we should avoid `...` in `nixpkgs`.
