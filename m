From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 14:09:41 +0000
Message-ID: <330300.rc1693963722@nixpkgs.nixlore.dev>
In-Reply-To: <330300.rc1693703344@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev> <330300.rc1693703344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#discussion_r1693963722
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
> @@ -1,32 +1,36 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  tk,
> +  tcllib,
> +  tcl,
> +  tkremind ? true,

Great suggestion, thanks @AndersonTorres, I've update this PR accordingly.
