From: "thoelze1" <thoelze1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xmonad: fails to compile xmonad.hs config
Date: Mon, 07 Apr 2025 23:03:27 +0000
Message-ID: <395878.c2784820546@nixpkgs.nixlore.dev>
In-Reply-To: <395878@nixpkgs.nixlore.dev>
References: <395878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395878#issuecomment-2784820546
X-GitHub-Login: thoelze1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct--thanks for your help. I got a custom `xmonad.hs` config working by referencing the sample configuration from the `services.xserver.windowManager.xmonad.config` section of `man configuration.nix`. The crucial difference is using `launch` instead of `xmonad` in `main` (which is explained in the manual).
