From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: add gnupg to systemd service path in module
Date: Thu, 20 Mar 2025 15:30:20 +0000
Message-ID: <391358.rc2005909594@nixpkgs.nixlore.dev>
In-Reply-To: <391358.patch.66558a30aa80@nixpkgs.nixlore.dev>
References: <391358@nixpkgs.nixlore.dev> <391358.patch.66558a30aa80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391358#discussion_r2005909594
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
> @@ -100,6 +100,7 @@ in
>        path = [
>          config.systemd.package
>          pkgs.git
> +        pkgs.gnupg

I don't think this should be included in the default configuration, thats what `runtimePackages` is for.
