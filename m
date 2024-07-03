From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Wed, 03 Jul 2024 23:37:53 +0000
Message-ID: <307880.rc1664910748@nixpkgs.nixlore.dev>
In-Reply-To: <307880@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1664910748
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
> @@ -0,0 +1,1239 @@
> +From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001

if this is not preventing compile failures or known bugs it should not be part of the change, it just seems to add to maintenance burden -- fixing all code to align with the c++ std isn't a requirement for pkgs, AFAIK
