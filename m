From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.numcodecs: 0.13.0 -> 0.13.1
Date: Sat, 02 Nov 2024 19:27:48 +0000
Message-ID: <352309.rc1826713098@nixpkgs.nixlore.dev>
In-Reply-To: <352309.rc1826498668@nixpkgs.nixlore.dev>
References: <352309@nixpkgs.nixlore.dev> <352309.rc1826498668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352309#discussion_r1826713098
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -2,36 +2,58 @@
> [...]
> +  patches = [
> +    # A rebased version of:
> +    # https://github.com/zarr-developers/numcodecs/pull/569
> +    #
> +    # From some reason it fails to apply, even when the PR doesn't merge
> +    # conflict:
> +    ./system-libs.patch
> +  ];

> I think this patch is useful, but I doubt it will be maintained. In fact, the maintainer is [reluctant to accept it](https://github.com/zarr-developers/numcodecs/pull/569#issuecomment-2323026157) at the moment and there has been no response for 2 months. So I don't want to accept it now.

Hmm I was thinking of maintaining if myself, but I agree it may be too much, and I can maintain that patch on my local overlays.. I sent my word never the less at https://github.com/zarr-developers/numcodecs/pull/569 .
