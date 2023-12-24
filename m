From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix-watch-store: allow to set a signing key
Date: Sun, 24 Dec 2023 10:27:55 +0000
Message-ID: <276294.rc1435800816@nixpkgs.nixlore.dev>
In-Reply-To: <276294.rc1435640822@nixpkgs.nixlore.dev>
References: <276294@nixpkgs.nixlore.dev> <276294.rc1435640822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276294#discussion_r1435800816
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -69,6 +77,7 @@ in
>          DynamicUser = true;
>          LoadCredential = [
>            "cachix-token:${toString cfg.cachixTokenFile}"
> +          "signing-key:${toString cfg.signingKeyFile}"

It should be optional, you are totally right. Should not have marked this ready right before leaving the office yesterday. Thanks!
