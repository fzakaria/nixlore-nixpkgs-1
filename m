From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tslib: init at 1.23
Date: Sat, 05 Oct 2024 18:59:11 +0000
Message-ID: <345302.rc1788677337@nixpkgs.nixlore.dev>
In-Reply-To: <345302.rc1788590269@nixpkgs.nixlore.dev>
References: <345302@nixpkgs.nixlore.dev> <345302.rc1788590269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345302#discussion_r1788677337
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  clangStdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +clangStdenv.mkDerivation (finalAttrs: {

Ah I thought it depended on clang.
