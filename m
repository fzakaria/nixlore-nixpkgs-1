From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 23 Jan 2024 00:19:49 +0000
Message-ID: <275195.rc1462581899@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.c5ac684ad8ef@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.c5ac684ad8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1462581899
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
> @@ -35,6 +34,20 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +      name = "fix-gcc13-compilation-1";
> +      url = "https://github.com/Farama-Foundation/Arcade-Learning-Environment/commit/ebd64c03cdaa3d8df7da7c62ec3ae5795105e27a.patch";
> +      hash = "sha256-NMz0hw8USOj88WryHRkMQNWznnP6+5aWovEYNuocQ2c=";
> +    })
> +    (fetchpatch {
> +      name = "fix-gcc13-compilation-2";
> +      url = "https://github.com/Farama-Foundation/Arcade-Learning-Environment/pull/503/commits/6746dd7fe45e2ee5cb1a717be9e2faf51a3749ba.patch";

The `pull/..../commits/...` links may get broken IIRC if the PR is force-pushed or something
