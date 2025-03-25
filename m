From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix eval of tests
Date: Tue, 25 Mar 2025 14:33:58 +0000
Message-ID: <393063.rc2012247626@nixpkgs.nixlore.dev>
In-Reply-To: <393063.patch.ad175bca297c@nixpkgs.nixlore.dev>
References: <393063@nixpkgs.nixlore.dev> <393063.patch.ad175bca297c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393063#discussion_r2012247626
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -1,6 +1,7 @@
>  { system ? builtins.currentSystem
>  , config ? { }
>  , pkgs ? import ../../.. { inherit system config; }
> +, lib ? pkgs.lib

```suggestion

```

`lib` is already in scope through `with pkgs.lib` ?
