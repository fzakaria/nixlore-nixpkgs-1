From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-synapse: split into multiple packages in by-name
Date: Wed, 19 Feb 2025 16:02:24 +0000
Message-ID: <382659.rc1961961240@nixpkgs.nixlore.dev>
In-Reply-To: <382659.rc1958879127@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev> <382659.rc1958879127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659#discussion_r1961961240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-appservice-slack/package.nix b/pkgs/by-name/ma/matrix-appservice-slack/package.nix
> @@ -3,13 +3,15 @@
> [...]
>    mkYarnPackage,
> -  nodejs,
> +  nodejs_18,
>  }:
>  
>  let
>    data = lib.importJSON ./pin.json;
> +  matrix-sdk-crypto-nodejs = matrix-sdk-crypto-nodejs-0_1_0-beta_3;

LGTM
