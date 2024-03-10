From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Sun, 10 Mar 2024 11:38:30 +0000
Message-ID: <271658.rc1518828185@nixpkgs.nixlore.dev>
In-Reply-To: <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1518828185
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-meta/package.nix b/pkgs/by-name/cl/clash-meta/package.nix
> @@ -1,45 +1,13 @@
> -{ lib
> -, fetchFromGitHub
> -, buildGoModule
> -}:
> +{ mihomo }:
>  
> -buildGoModule rec {
> +mihomo.overrideAttrs (finalAttrs: previousAttrs: {

What is the difference between mihomo and clash-meta?
Or the idea is just backwards compatibility?
