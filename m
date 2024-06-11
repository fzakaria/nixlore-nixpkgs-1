From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Tue, 11 Jun 2024 23:07:41 +0000
Message-ID: <319137.rc1635572478@nixpkgs.nixlore.dev>
In-Reply-To: <319137.rc1635514638@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev> <319137.rc1635514638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635572478
X-GitHub-Login: jonringer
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

IIRC, onnxruntime is loosely correlated to onnx (the python package) so the don't have to be in lockstep. Although, I would probably prefer that we try to move to a world where we don't vendor a local copy.
