From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 16:19:57 +0000
Message-ID: <285821.rc1481746213@nixpkgs.nixlore.dev>
In-Reply-To: <285821.patch.284784732bf3@nixpkgs.nixlore.dev>
References: <285821@nixpkgs.nixlore.dev> <285821.patch.284784732bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285821#discussion_r1481746213
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -27,64 +27,67 @@ let
> [...]
>  
>    eigen = fetchFromGitLab {
>      owner = "libeigen";
>      repo = "eigen";
> -    rev = "d10b27fe37736d2944630ecd7557cefa95cf87c9";
> -    sha256 = "sha256-Lmco0s9gIm9sIw7lCr5Iewye3RmrHEE4HLfyzRkQCm0=";
> +    rev = "e7248b26a1ed53fa030c5c459f7ea095dfd276ac";
> +    hash = "sha256-uQ1YYV3ojbMVfHdqjXRyUymRPjJZV3WHT36PTxPRius=";

It may seem out of scope, but can we please try remove this and patch the source to use `FIND_PACKAGE_ARGS` instead
