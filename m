From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Fri, 16 Feb 2024 15:52:58 +0000
Message-ID: <288422.rc1492670017@nixpkgs.nixlore.dev>
In-Reply-To: <288422.patch.e36b4564d286@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev> <288422.patch.e36b4564d286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#discussion_r1492670017
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanopb/generator-out.nix b/pkgs/by-name/na/nanopb/generator-out.nix
> @@ -0,0 +1,59 @@
> [...]
> +, python3
> +, writeTextFile
> +, protobuf
> +, src
> +, version
> +}:
> +let
> +  pyproject_toml = writeTextFile {

Have you considered contributing this `pyproject.toml` upstream? Apparently they used to have one so I think they'd be open to it.
