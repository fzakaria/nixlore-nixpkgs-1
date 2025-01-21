From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 21:56:07 +0000
Message-ID: <355629.rc1924413617@nixpkgs.nixlore.dev>
In-Reply-To: <355629.rc1923656568@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.rc1923656568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1924413617
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gz-utils/generic.nix b/pkgs/development/libraries/gz-utils/generic.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-utils";
> +  inherit version;
> +
> +  src = fetchFromGitHub rec {
> +    owner = "gazebosim";
> +    repo = "gz-utils";
> +    rev = "${

Disregard the above message. There are tags available to use.
