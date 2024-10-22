From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Tue, 22 Oct 2024 20:11:12 +0000
Message-ID: <348187.rc1811322857@nixpkgs.nixlore.dev>
In-Reply-To: <348187.rc1810006068@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev> <348187.rc1810006068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#discussion_r1811322857
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
> @@ -0,0 +1,54 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  options,

Probably spurious.
