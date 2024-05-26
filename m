From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Sun, 26 May 2024 15:25:51 +0000
Message-ID: <313358.rc1615224579@nixpkgs.nixlore.dev>
In-Reply-To: <313358.rc1613296469@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.rc1613296469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1615224579
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -4,6 +4,7 @@
>  , bash-completion
>  , pkg-config
>  , perl
> +, withPython ? true, python3

How about just `pythonBindings`?
