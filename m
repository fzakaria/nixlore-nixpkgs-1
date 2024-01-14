From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Sun, 14 Jan 2024 01:28:46 +0000
Message-ID: <275195.rc1451636383@nixpkgs.nixlore.dev>
In-Reply-To: <275195.r1820129132@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.r1820129132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1451636383
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
> @@ -4,17 +4,19 @@
> [...]
>  , lib
>  , mujoco
> +, absl-py
> +, etils
>  , numpy
> +, pyopengl
>  , perl
> -, pkgs

Let's keep the alphabetical order here.
