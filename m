From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hylafaxplus: fix with new `libtiff_4_5`
Date: Mon, 30 Oct 2023 11:14:39 +0000
Message-ID: <264226.rc1376039826@nixpkgs.nixlore.dev>
In-Reply-To: <264226.rc1375514187@nixpkgs.nixlore.dev>
References: <264226@nixpkgs.nixlore.dev> <264226.rc1375514187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264226#discussion_r1376039826
X-GitHub-Login: Yarny0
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

Done.
