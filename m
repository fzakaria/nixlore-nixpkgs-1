From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Tue, 03 Sep 2024 19:39:18 +0000
Message-ID: <318540.rc1742583686@nixpkgs.nixlore.dev>
In-Reply-To: <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1742583686
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix b/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
> @@ -0,0 +1,84 @@
> +{ config, lib, pkgs, options, utils }:

Please pass this new file through `nixfmt-rfc-style`
