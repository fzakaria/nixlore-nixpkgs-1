From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinctui: init at 2.7.1
Date: Thu, 28 Dec 2023 16:28:39 +0000
Message-ID: <276541.rc1437767525@nixpkgs.nixlore.dev>
In-Reply-To: <276541.rc1437200771@nixpkgs.nixlore.dev>
References: <276541@nixpkgs.nixlore.dev> <276541.rc1437200771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276541#discussion_r1437767525
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boinctui/package.nix b/pkgs/by-name/bo/boinctui/package.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, expat, ncurses, openssl }:
> +
> +stdenv.mkDerivation {
> +  pname = "boinctui";
> +  version = "2.7.1";

Alright, thanks for the explanation & reference! I change it. :+1:
