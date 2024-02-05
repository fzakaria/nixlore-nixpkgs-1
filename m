From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: 9.4 -> 9.7
Date: Mon, 05 Feb 2024 22:53:04 +0000
Message-ID: <272425.rc1479023776@nixpkgs.nixlore.dev>
In-Reply-To: <272425.rc1479011761@nixpkgs.nixlore.dev>
References: <272425@nixpkgs.nixlore.dev> <272425.rc1479011761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272425#discussion_r1479023776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -18,53 +18,57 @@
>  , zlib
>  }:
>  
> +let
> +  pybind11_protobuf = fetchFromGitHub {
> +    owner = "pybind";
> +    repo = "pybind11_protobuf";
> +    rev = "b713501f1da56d9b76c42f89efd00b97c26c9eac";

I had to use `b713501f1da56d9b76c42f89efd00b97c26c9eac` for the build to succeed, probably due to some mismatches as in google/or-tools#4027.
