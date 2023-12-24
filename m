From: "Noodlesalat" <Noodlesalat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Sun, 24 Dec 2023 18:33:23 +0000
Message-ID: <266283.rc1435866128@nixpkgs.nixlore.dev>
In-Reply-To: <266283.rc1412894677@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev> <266283.rc1412894677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#discussion_r1435866128
X-GitHub-Login: Noodlesalat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ping.nix b/nixos/modules/services/monitoring/prometheus/exporters/ping.nix
> @@ -0,0 +1,57 @@
> +{ config, lib, pkgs, options }:
> +
> +with lib;
> +
> +let
> +  # for convenience we define cfg here

Comment removed :)
