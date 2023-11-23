From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 23 Nov 2023 03:37:10 +0000
Message-ID: <269358.rc1402888698@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1402876797@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1402876797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1402888698
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-common/package.nix b/pkgs/by-name/li/linien-common/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "linien-common";

There's a `setup.py` for the `linien-common`. I think it can be a standalone package.
