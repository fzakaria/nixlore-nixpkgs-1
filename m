From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Tue, 01 Apr 2025 18:50:17 +0000
Message-ID: <392018.rc2023504044@nixpkgs.nixlore.dev>
In-Reply-To: <392018.rc2023499630@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.rc2023499630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2023504044
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.md b/nixos/modules/services/networking/anubis.md
> @@ -0,0 +1,66 @@
> [...]
> +```
> +
> +If Unix domain sockets are not needed or desired, this module supports operating with only TCP sockets.
> +
> +```nix
> +{
> +  services.anubis = {
> +    createDefaultUser = false; # take advantage of systemd's DynamicUser

:facepalm: thanks for the catch.
