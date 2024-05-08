From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Wed, 08 May 2024 19:55:40 +0000
Message-ID: <310112.rc1594556369@nixpkgs.nixlore.dev>
In-Reply-To: <310112.rc1594331450@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.rc1594331450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1594556369
X-GitHub-Login: pbsds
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

fairly common hardening found elsewhere in nixpkgs, tags are commonly considered fixed, while branch heads may move
