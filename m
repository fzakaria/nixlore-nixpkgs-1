From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Wed, 30 Apr 2025 08:33:14 +0000
Message-ID: <402320.rc2068164693@nixpkgs.nixlore.dev>
In-Reply-To: <402320.rc2068082185@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev> <402320.rc2068082185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2068164693
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
> @@ -80,16 +84,6 @@ buildPythonPackage rec {
> [...]
> -  # The tests require a functional git installation
> -  # which requires a valid HOME directory.
> -  preCheck = ''
> -    export HOME="$(mktemp -d)"
> -
> -    git config --global user.name "Nix Builder"
> -    git config --global user.email "nix-builder@nixos.org"
> -    git init .

Nice catch, fixed.
