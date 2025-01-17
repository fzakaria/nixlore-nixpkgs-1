From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanobench: init at 4.3.11
Date: Fri, 17 Jan 2025 13:23:08 +0000
Message-ID: <374269.rc1920186539@nixpkgs.nixlore.dev>
In-Reply-To: <374269.rc1918958689@nixpkgs.nixlore.dev>
References: <374269@nixpkgs.nixlore.dev> <374269.rc1918958689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374269#discussion_r1920186539
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nanobench";
> +  version = "4.3.11";
> +
> +  src = fetchFromGitHub {

Should be working as intended. An update commit will be created and a PR will be opened automatically when the update bot detects a new version. Alternatively, it might be connected to a similar [issue](https://github.com/nix-community/nixpkgs-update/issues/392). It should however work in the CI pipeline.
