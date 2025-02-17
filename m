From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.configshell: change format to pyproject
Date: Mon, 17 Feb 2025 21:21:33 +0000
Message-ID: <382932.rc1958783870@nixpkgs.nixlore.dev>
In-Reply-To: <382932.patch.bd383c46aadf@nixpkgs.nixlore.dev>
References: <382932@nixpkgs.nixlore.dev> <382932.patch.bd383c46aadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382932#discussion_r1958783870
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configshell/default.nix b/pkgs/development/python-modules/configshell/default.nix
> @@ -23,6 +25,8 @@ buildPythonPackage rec {
>      pyparsing
>      six
>      urwid
> +    hatchling
> +    hatch-vcs

These go into `build-system`
