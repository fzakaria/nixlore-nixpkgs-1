From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Mon, 04 Nov 2024 19:50:00 +0000
Message-ID: <353607.rc1828297026@nixpkgs.nixlore.dev>
In-Reply-To: <353607.rc1827543760@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev> <353607.rc1827543760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#discussion_r1828297026
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -0,0 +1,181 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,

I'm glad I'm not the only one confused by that error! I wonder how hard that would be to fix (I'm sue the error handling is way above my pay grade, that's hard stuff, I'm just thinking of knowing how to uncompress a ztd file).
