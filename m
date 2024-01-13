From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sat, 13 Jan 2024 15:16:04 +0000
Message-ID: <275195.rc1451550616@nixpkgs.nixlore.dev>
In-Reply-To: <275195.r1820031561@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.r1820031561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1451550616
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -63,6 +71,7 @@ buildPythonPackage rec {
>      description =
>        "Python bindings for MuJoCo: a general purpose physics simulator.";
>      homepage = "https://mujoco.org/";
> +    changelog = "https://github.com/google-deepmind/mujoco/releases/tag/${version}";

Might as well add this link to the C library while we are at it.
