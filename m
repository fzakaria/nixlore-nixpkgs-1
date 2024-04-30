From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Tue, 30 Apr 2024 12:21:03 +0000
Message-ID: <306644.rc1584707959@nixpkgs.nixlore.dev>
In-Reply-To: <306644.rc1584690345@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev> <306644.rc1584690345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#discussion_r1584707959
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, wget }:
> +
> +stdenv.mkDerivation rec {

good point, it's all bash
