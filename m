From: "vunso" <vunso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Sun, 09 Jun 2024 08:09:34 +0000
Message-ID: <318306.rc1632204861@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632204861
X-GitHub-Login: vunso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> +{ lib, pkgs, config, ... }:

@flokli Thanks for change, I was thinking if `grafana-alloy.nix` can go under `nixos/modules/services/logging` instead of `nixos/modules/services/monitoring` as previously [promtail.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/logging/promtail.nix) was under same directory and alloy will replace promtail later on.
