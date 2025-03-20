From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: add gnupg to systemd service path in module
Date: Thu, 20 Mar 2025 15:56:08 +0000
Message-ID: <391358.rc2005966472@nixpkgs.nixlore.dev>
In-Reply-To: <391358.rc2005909594@nixpkgs.nixlore.dev>
References: <391358@nixpkgs.nixlore.dev> <391358.rc2005909594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391358#discussion_r2005966472
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
> @@ -100,6 +100,7 @@ in
>        path = [
>          config.systemd.package
>          pkgs.git
> +        pkgs.gnupg

I am not sure how I missed that, I guess my brain is more scrambled these days than I realize. Validating now.
