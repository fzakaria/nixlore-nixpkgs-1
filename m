From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sat, 07 Sep 2024 15:44:26 +0000
Message-ID: <338264.rc1748467626@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1739364026@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1739364026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1748467626
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +100,126 @@ let
>        unzip
>        which
>        zip
> +      runJdk
> +      makeWrapper
>      ];
>  
> +  # Bootstrap an existing Bazel so we can vendor deps with vendor mode

This now should work for all supported platforms, though I haven't tested it on all of them yet.
