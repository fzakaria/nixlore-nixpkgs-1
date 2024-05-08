From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Wed, 08 May 2024 16:49:23 +0000
Message-ID: <310112.rc1594331450@nixpkgs.nixlore.dev>
In-Reply-To: <310112.patch.00d5ab8566c1@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.patch.00d5ab8566c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1594331450
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/base.nix b/pkgs/development/ocaml-modules/ffmpeg/base.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "1.1.11";
>  
>    src = fetchFromGitHub {
>      owner = "savonet";
>      repo = "ocaml-ffmpeg";
> -    rev = "v${version}";
> -    sha256 = "sha256-XqZATaxpW0lEdrRTXVTc0laQAx437+eoa/zOzZV1kHk=";
> +    rev = "refs/tags/v${version}";

Why do we need this suddenly? Is there a branch with the same name?
