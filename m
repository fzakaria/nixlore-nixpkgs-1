From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: fix eval
Date: Fri, 13 Jun 2025 15:49:50 +0000
Message-ID: <416235.rc2145398357@nixpkgs.nixlore.dev>
In-Reply-To: <416235.patch.9a74dcd00de0@nixpkgs.nixlore.dev>
References: <416235@nixpkgs.nixlore.dev> <416235.patch.9a74dcd00de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416235#discussion_r2145398357
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -40,6 +40,8 @@ with pkgs;
>                (filter (n: n != "gccCrossLibcStdenv"))
>                (filter (n: n != "gcc49Stdenv"))
>                (filter (n: n != "gcc6Stdenv"))
> +              (filter (n: n != "gcc7Stdenv"))

Not your doing, but would love to rewrite this function to be more explicit. This blocklisting approach has the appearance of generality without the reality thereof.
