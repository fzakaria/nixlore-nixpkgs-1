From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: check config, more tests & update desc
Date: Fri, 22 Nov 2024 19:08:44 +0000
Message-ID: <353950.rc1854521439@nixpkgs.nixlore.dev>
In-Reply-To: <353950.rc1854219210@nixpkgs.nixlore.dev>
References: <353950@nixpkgs.nixlore.dev> <353950.rc1854219210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353950#discussion_r1854521439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
> @@ -1,18 +1,78 @@
> -{ config, pkgs, lib, ... }:
> -
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:

There were a bunch of unrelated changes. My general suggestion is: make one commit that does formatting and another one after that making actual changes. Then, reviewers can go through the changes commit-by-commit.
