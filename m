From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepcool-digital-linux: init package and module
Date: Sat, 21 Jun 2025 09:31:30 +0000
Message-ID: <418236.rc2159989979@nixpkgs.nixlore.dev>
In-Reply-To: <418236.rc2159984052@nixpkgs.nixlore.dev>
References: <418236@nixpkgs.nixlore.dev> <418236.rc2159984052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418236#discussion_r2159989979
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/deepcool-digital-linux.nix b/nixos/modules/services/hardware/deepcool-digital-linux.nix
> @@ -0,0 +1,47 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.hardware.deepcool-digital-linux;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.NotAShelf ];

I don't know, is it? Modules have less maintainers on average, and this module is quite basic so not really expecting any additions to maintainers.
