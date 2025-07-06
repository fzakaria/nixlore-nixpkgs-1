From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weidu: add mainProgram and cleanups
Date: Sun, 06 Jul 2025 13:43:45 +0000
Message-ID: <421419.rc2188299337@nixpkgs.nixlore.dev>
In-Reply-To: <421419.rc2176831376@nixpkgs.nixlore.dev>
References: <421419@nixpkgs.nixlore.dev> <421419.rc2176831376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421419#discussion_r2188299337
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elkhound/package.nix b/pkgs/by-name/el/elkhound/package.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
>      perl
>    ];
>  
> +  cmakeFlags = [ "-Wno-dev" ]; # it vomits warnings that only upstream cares about

I have disabled them on purpose in a few packages I maintain where I don't do any upstream work because from a packaging point of view, it's just noise.

I'll go ahead and merge this. Thanks to all for taking the time to review.
