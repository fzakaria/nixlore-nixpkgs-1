From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Sun, 09 Jun 2024 09:29:46 +0000
Message-ID: <318306.rc1632219492@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632204861@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632204861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632219492
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> +{ lib, pkgs, config, ... }:

It can also act as a replacement for grafana-agent, prometheus, otlp-collector etc.

It can collect metrics, logs, traces and profiles, it's definitely not just about collecting logs.
