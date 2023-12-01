From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Fri, 01 Dec 2023 16:26:22 +0000
Message-ID: <271023.rc1412331169@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1412143646@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1412143646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1412331169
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

Oh okay, thank you. Just a bit disappointed in myself that I tested stuff and there are still issues, but thats fine :smile: I created a simple devshell with a bunch of pre-commit checks that will hopefully catch this stuff in the future.

`pywalfox-native: refactor` is fine? :pray:
