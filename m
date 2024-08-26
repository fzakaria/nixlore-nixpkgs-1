From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Mon, 26 Aug 2024 21:20:23 +0000
Message-ID: <337557.rc1731840364@nixpkgs.nixlore.dev>
In-Reply-To: <337557.r2261670061@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev> <337557.r2261670061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#discussion_r1731840364
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fragment-mono/default.nix b/pkgs/data/fonts/fragment-mono/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenvNoCC, fetchzip }:

Move the file to `pkgs/by-name/fr/fragment-mono/package.nix`.
