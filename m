From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Sun, 09 Jun 2024 15:18:21 +0000
Message-ID: <318306.rc1632322540@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632204861@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632204861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632322540
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> +{ lib, pkgs, config, ... }:

@vunso Promtail likely won't be replaced by Alloy; Alloy uses Promtail under the hood for all its `loki.source`, `loki.process` and `loki.relabel` blocks.
