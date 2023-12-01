From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Fri, 01 Dec 2023 15:48:13 +0000
Message-ID: <271023.rc1412270492@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1412143646@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1412143646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1412270492
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywalfox-native/package.nix b/pkgs/by-name/py/pywalfox-native/package.nix
> @@ -0,0 +1,22 @@
> +{ lib, python3, fetchPypi }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +    pname = "pywalfox-native";

@AndersonTorres I apologize for the inconvenience. For my other nix projects I usually setup devshells with alejandra and other lints (deadnix, statix, nil, ...) with direnv linked straight to my emacs, however, this doesn't fit CONTRIBUTING.md so I was checking it manually which is obviously error prone. To be honest I kind of hoped that there would be either pre-commit checks or CI checks for the code styleguide which would pick up any of my possible style mismatches.

Anyway, I apologize once again and should I create a new PR or how should I handle this situation? :pray:
