From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Systemd: cosmetic modifications
Date: Thu, 21 Mar 2024 10:18:11 +0000
Message-ID: <271085.rc1533592784@nixpkgs.nixlore.dev>
In-Reply-To: <271085.patch.67643f8ec84b@nixpkgs.nixlore.dev>
References: <271085@nixpkgs.nixlore.dev> <271085.patch.67643f8ec84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271085#discussion_r1533592784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -68,16 +68,17 @@
> [...]
>    # on splicing. Splicing will evaluate the adjacent (pkgsHostTarget) llvmPackages
>    # which is sometimes problematic: llvmPackages.clang looks at targetPackages.stdenv.cc
> -  # which, in the unfortunate case of pkgsCross.ghcjs, `throw`s. If we explicitly
> -  # take buildPackages.llvmPackages, this is no problem because
> -  # `buildPackages.targetPackages.stdenv.cc == stdenv.cc` relative to us. Working
> -  # around this is important, because systemd is in the dependency closure of
> -  # GHC via emscripten and jdk.
> +  # which, in the unfortunate case of pkgsCross.ghcjs, `throw`s. If we

I am not a fan of enforcing 80 line length limits. For some people like me it makes reading the text harder than necessary and sometimes I need to reformat the text to understand it. I would appreciate it more, if we switched to one sentence per line which is easier to read and exposes long and hard to understand sentences.
