From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: add loadCredential option
Date: Thu, 22 Aug 2024 12:09:42 +0000
Message-ID: <329507.rc1726935099@nixpkgs.nixlore.dev>
In-Reply-To: <329507.patch.5b0d08b8a242@nixpkgs.nixlore.dev>
References: <329507@nixpkgs.nixlore.dev> <329507.patch.5b0d08b8a242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329507#discussion_r1726935099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -52,6 +53,17 @@ with lib;
>            See <https://www.v2fly.org/en_US/config/overview.html>.
>          '';
>        };
> +
> +      loadCredential = mkOption {

Why does this need to variable? Can't we hardcode this?
