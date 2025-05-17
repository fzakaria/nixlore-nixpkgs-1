From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: rev2 enhancements to path handling, manpages, shell-completion
Date: Sat, 17 May 2025 02:38:11 +0000
Message-ID: <402678.rc2093844704@nixpkgs.nixlore.dev>
In-Reply-To: <402678.rc2091225673@nixpkgs.nixlore.dev>
References: <402678@nixpkgs.nixlore.dev> <402678.rc2091225673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402678#discussion_r2093844704
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -42,8 +82,23 @@ rustPlatform.buildRustPackage rec {
>      iproute2
>    ];
>  
> +  # todo elvish
> +  postInstall = ''

fixed cross compilation in latest commit
