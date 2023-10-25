From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Wed, 25 Oct 2023 20:16:51 +0000
Message-ID: <263214.rc1372280406@nixpkgs.nixlore.dev>
In-Reply-To: <263214.rc1372239523@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.rc1372239523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1372280406
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub, uthash, meson, ninja, cmake, check, pkg-config }:

Did you push the change ?
