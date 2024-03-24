From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sun, 24 Mar 2024 01:01:13 +0000
Message-ID: <298042.rc1536716583@nixpkgs.nixlore.dev>
In-Reply-To: <298042@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1536716583
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/generic.nix b/pkgs/applications/networking/browsers/brave/generic.nix
> @@ -0,0 +1,218 @@
> +{ lib, stdenv, fetchurl, wrapGAppsHook, makeWrapper

Nit: rename this file to `make-brave.nix` instead of `generic.nix`.

(Seriously, `generic.nix` is such an ugly name!)
