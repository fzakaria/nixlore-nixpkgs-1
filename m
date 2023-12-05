From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2023.44 -> 2023.48
Date: Tue, 05 Dec 2023 12:58:45 +0000
Message-ID: <270941.rc1415569216@nixpkgs.nixlore.dev>
In-Reply-To: <270941.patch.caa1a062dd07@nixpkgs.nixlore.dev>
References: <270941@nixpkgs.nixlore.dev> <270941.patch.caa1a062dd07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270941#discussion_r1415569216
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation {
>  
>    # vcreate_test.v requires git, so we must remove it when building the tools.
>    preInstall = ''
> -    mv cmd/tools/vcreate/vcreate_test.v $HOME/vcreate_test.v
> +    mv cmd/tools/vcreate/vcreate_init_test.v $HOME/vcreate_init_test.v

This doesn't seem to be necessary (any more). Either way the vcreate test is skipped.
