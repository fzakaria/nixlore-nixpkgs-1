From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Sun, 03 Dec 2023 05:01:19 +0000
Message-ID: <271233.rc1413003263@nixpkgs.nixlore.dev>
In-Reply-To: <271233.rc1411460267@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev> <271233.rc1411460267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#discussion_r1413003263
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -18,6 +19,7 @@
>  , yosys-bluespec
>  , yosys-ghdl
>  , yosys-symbiflow
> +, enablePython ? false # enable python binding

I know it doesn't rely on the python binding, I just meant to say "most users will practically have python in their closure already" for reasons like that, which means this is a very small thing to add, relatively.
