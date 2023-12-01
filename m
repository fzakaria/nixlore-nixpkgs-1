From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Fri, 01 Dec 2023 00:33:19 +0000
Message-ID: <271233.rc1411460267@nixpkgs.nixlore.dev>
In-Reply-To: <271233.patch.509ba0840ba9@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev> <271233.patch.509ba0840ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#discussion_r1411460267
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

Users of tools like `sby` will already need Python anyway; I think it's also enabled in the `nextpnr` build. We can probably go ahead and enable this safely, I think?
