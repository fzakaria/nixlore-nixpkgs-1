From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatito: init at 0.1.1
Date: Fri, 29 Mar 2024 10:42:40 +0000
Message-ID: <299177.rc1544349329@nixpkgs.nixlore.dev>
In-Reply-To: <299177.rc1544320052@nixpkgs.nixlore.dev>
References: <299177@nixpkgs.nixlore.dev> <299177.rc1544320052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299177#discussion_r1544349329
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatito/package.nix b/pkgs/by-name/fl/flatito/package.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, ruby, buildRubyGem, bundlerEnv }:
> +let
> +  deps = bundlerEnv rec {
> +    name = "flatito-${version}";
> +    source.sha256 = lib.fakeSha256;

It seems it can be removed the source.sha256 thing. I don't know why is was there :)
