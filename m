From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hylafaxplus: fix with new `libtiff_4_5`
Date: Sun, 29 Oct 2023 21:18:31 +0000
Message-ID: <264226.rc1375514187@nixpkgs.nixlore.dev>
In-Reply-To: <264226.patch.cd3771c7097b@nixpkgs.nixlore.dev>
References: <264226@nixpkgs.nixlore.dev> <264226.patch.cd3771c7097b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264226#discussion_r1375514187
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9296,7 +9296,7 @@ with pkgs;
>      stdenv = gcc8Stdenv;
>    };
>  
> -  hylafaxplus = callPackage ../servers/hylafaxplus { };
> +  hylafaxplus = callPackage ../servers/hylafaxplus { libtiff = libtiff_4_5; };

I suggest adding inline comment here why you need pinned version: just mention needed utilities here.

Otherwise looks great!
