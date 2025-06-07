From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Sat, 07 Jun 2025 19:28:27 +0000
Message-ID: <413997.rc2134102588@nixpkgs.nixlore.dev>
In-Reply-To: <413997.patch.4469a34d9757@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev> <413997.patch.4469a34d9757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#discussion_r2134102588
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -1,99 +1,110 @@
> [...]
> -  stdenv,
> -  lib,
>    fetchFromGitHub,
> -  fetchurl,
> -  autoPatchelfHook,
> +  fetchNuGet,
> +  glib,
> +  gtk-sharp-2_0,

Why didn't you update to version 3 of the library? I think that would make sense to test the newer version.
