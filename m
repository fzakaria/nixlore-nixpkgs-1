From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 01:41:06 +0000
Message-ID: <266886.rc1390314897@nixpkgs.nixlore.dev>
In-Reply-To: <266886.rc1390310473@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev> <266886.rc1390310473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#discussion_r1390314897
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -3,6 +3,42 @@
>  stdenv:
>  
>  let
> +  inherit (lib)

It's also more concise, for what it's worth.
