From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,git}: commonify patches
Date: Fri, 16 Aug 2024 05:57:35 +0000
Message-ID: <333521.rc1719369428@nixpkgs.nixlore.dev>
In-Reply-To: <333521.patch.77f6edfd5992@nixpkgs.nixlore.dev>
References: <333521@nixpkgs.nixlore.dev> <333521.patch.77f6edfd5992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333521#discussion_r1719369428
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -74,7 +74,222 @@ let
> [...]
> +              "compiler-rt/armv7l.patch" = [
> +                {
> +                  before = "15";
> +                  after = "13";
> +                  path = ../13;
> +                }
> +              ];
> +              "compiler-rt/gnu-install-dirs.patch" = [

possible error here?
