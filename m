From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Sun, 03 Dec 2023 07:50:46 +0000
Message-ID: <271233.rc1413020217@nixpkgs.nixlore.dev>
In-Reply-To: <271233.rc1411460267@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev> <271233.rc1411460267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#discussion_r1413020217
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -18,6 +19,7 @@
>  , yosys-bluespec
>  , yosys-ghdl
>  , yosys-symbiflow
> +, enablePython ? false # enable python binding

Ah, yeah, didn't occur to me to think of users for who Python isn't pulled in one way or other already
