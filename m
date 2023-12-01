From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Fri, 01 Dec 2023 06:03:22 +0000
Message-ID: <271233.rc1411649328@nixpkgs.nixlore.dev>
In-Reply-To: <271233.rc1411460267@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev> <271233.rc1411460267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#discussion_r1411649328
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

I don’t think SBY (or any YosysHQ project) relies on the Python binding; it is written in Python but connects to Yosys in other ways. In any case I am not opposed to enabling the binding by default, the heavy boost dependency is the only downside I think.
