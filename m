From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: 9.4 -> 9.7
Date: Mon, 05 Feb 2024 22:37:20 +0000
Message-ID: <272425.rc1479011761@nixpkgs.nixlore.dev>
In-Reply-To: <272425.patch.feb20da98fe5@nixpkgs.nixlore.dev>
References: <272425@nixpkgs.nixlore.dev> <272425.patch.feb20da98fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272425#discussion_r1479011761
X-GitHub-Login: andersk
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

According to https://github.com/google/or-tools/blob/v9.7/WORKSPACE#L228, this should be `5baa2dc9d93e3b608cde86dfa4b8c63aeab4ac78`.
