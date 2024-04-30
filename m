From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Tue, 30 Apr 2024 02:11:04 +0000
Message-ID: <306644.rc1584034984@nixpkgs.nixlore.dev>
In-Reply-To: <306644.patch.5b10517e438a@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev> <306644.patch.5b10517e438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#discussion_r1584034984
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, wget }:
> +
> +stdenv.mkDerivation rec {
> +  version = "7.4.8";
> +  pname = "junest";

```suggestion
  pname = "junest";
  version = "7.4.8";

```
