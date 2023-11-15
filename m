From: "brokenpip3" <brokenpip3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(bats): bats-libs add pre/postinstall hook and use finalAttrs, update bats-file to 0.4.0 and add bats-detik
Date: Wed, 15 Nov 2023 21:11:51 +0000
Message-ID: <265652.rc1394807574@nixpkgs.nixlore.dev>
In-Reply-To: <265652.rc1382597517@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev> <265652.rc1382597517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652#discussion_r1394807574
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
> @@ -47,6 +47,29 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "bats-core";
> +      repo = "bats-detik";
> +      rev = "v${version}";
> +      sha256 = "sha256-2BEIqRSc21oPjd9BgTLg5mGyAdNJYA2b7gZe7Nj2dks=";
> +    };
> +    dontBuild = true;
> +    installPhase = ''

Thank you so much for the super detail review and explanation! :clap:
