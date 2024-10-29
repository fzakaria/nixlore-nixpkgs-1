From: "ccdunder" <ccdunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 19:03:48 +0000
Message-ID: <352029.rc1821392505@nixpkgs.nixlore.dev>
In-Reply-To: <352029.rc1820748867@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev> <352029.rc1820748867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#discussion_r1821392505
X-GitHub-Login: ccdunder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
> @@ -5,9 +5,19 @@
>    pkg-config,
>    libxkbcommon,
>    python3,
> -  python3Packages,
> +
> +  # passthru.tests.sanity

I honestly don't know. I've seen it in other pkgs. Removed it for now.
