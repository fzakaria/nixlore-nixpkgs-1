From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monitorcontrol: init at 3.1.0
Date: Fri, 29 Dec 2023 16:32:14 +0000
Message-ID: <277472.rc1438328017@nixpkgs.nixlore.dev>
In-Reply-To: <277472.rc1438130550@nixpkgs.nixlore.dev>
References: <277472@nixpkgs.nixlore.dev> <277472.rc1438130550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277472#discussion_r1438328017
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monitorcontrol/default.nix b/pkgs/development/python-modules/monitorcontrol/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, fetchFromGitHub
> +, poetry-core
> +, pyudev
> +, pytestCheckHook
> +, voluptuous
> +}:
> +
> +buildPythonPackage rec {

It's primarily a library with a CLI for testing purposes.
