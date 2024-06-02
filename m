From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sun, 02 Jun 2024 14:02:46 +0000
Message-ID: <289690.rc1623429955@nixpkgs.nixlore.dev>
In-Reply-To: <289690.patch.0626ef812400@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.patch.0626ef812400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1623429955
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/4.13a.nix b/pkgs/development/tools/misc/texinfo/4.13a.nix
> @@ -1,4 +1,11 @@
> [...]
> +{
> +  stdenv,
> +  fetchurl,
> +  texinfo,
> +  ncurses,
> +  xz,
> +  lib,
> +}:

```
{ stdenv
, fetchurl
, ...
````
format is usually preferred. But I would actually keep the original line. After all, it is rather short and unlikely to ever change, given this is a legacy version.
