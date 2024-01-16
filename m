From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 16 Jan 2024 16:30:26 +0000
Message-ID: <275195.rc1453676904@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1451636383@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1451636383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1453676904
X-GitHub-Login: GaetanLepage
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

I think that it is fine now, right ?
