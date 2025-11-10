From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Mon, 10 Nov 2025 00:23:04 +0000
Message-ID: <424464.rc2508436984@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc2499872822@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc2499872822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2508436984
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -10,10 +10,12 @@
> [...]
>    zlib,
>    nixosTests,
>    nix-update-script,
>    ffmpegSupport ? true,
> +  plugins ? [ ],
>  }:
>  
>  buildGo124Module rec {

default go version causes a unit test to fail. I'll make the PR for the new release out today of navidrome which bumps their go.mod to 1.25 and see if that takes care of it.
