From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesnooze: init at 1.2
Date: Tue, 29 Apr 2025 13:47:21 +0000
Message-ID: <402594.rc2066514112@nixpkgs.nixlore.dev>
In-Reply-To: <402594.rc2065061740@nixpkgs.nixlore.dev>
References: <402594@nixpkgs.nixlore.dev> <402594.rc2065061740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402594#discussion_r2066514112
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesnooze/package.nix b/pkgs/by-name/bl/bluesnooze/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  fetchurl,
> +  lib,
> +  stdenv,
> +  unzip,
> +}:
> +stdenv.mkDerivation rec {

Oh that's a great idea, I've bumped into this problem many times when making overrides. Thanks!
