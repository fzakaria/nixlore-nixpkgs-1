From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sat, 21 Sep 2024 04:58:17 +0000
Message-ID: <323617.rc1769475213@nixpkgs.nixlore.dev>
In-Reply-To: <323617.rc1677172694@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev> <323617.rc1677172694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#discussion_r1769475213
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
> @@ -0,0 +1,83 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

As far as I found, this is a widely used pattern in modules... And several examples in the documentation (https://nixos.org/manual/nixos/stable/index.html#sec-writing-modules) do this.

Could you at least should what you think should be done instead?
Is this written somewhere in a reference or documentation, or is it custom nitpicking?
