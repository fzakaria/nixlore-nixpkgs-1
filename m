From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Tue, 11 Jun 2024 21:45:54 +0000
Message-ID: <319137.rc1635514638@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635514638
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -59,30 +62,36 @@ let
> [...]
>    onnx = fetchFromGitHub {
>      owner = "onnx";
>      repo = "onnx";
> -    rev = "refs/tags/v1.14.1";
> -    hash = "sha256-ZVSdk6LeAiZpQrrzLxphMbc1b3rNUMpcxcXPP8s/5tE=";
> +    rev = "refs/tags/v1.16.1";
> +    hash = "sha256-I1wwfn91hdH3jORIKny0Xc73qW2P04MjkVCgcaNnQUE=";
>    };

why are we vendoring `onnx`? it looks like there's an open MR to bump to 1.16 which would be compatible here https://github.com/NixOS/nixpkgs/pull/299313
