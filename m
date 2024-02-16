From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Fri, 16 Feb 2024 18:42:19 +0000
Message-ID: <288422.rc1492854628@nixpkgs.nixlore.dev>
In-Reply-To: <288422.rc1492670017@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev> <288422.rc1492670017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#discussion_r1492854628
X-GitHub-Login: liarokapisv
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

Yea I have a lot going on currently but I plan to do so. I also want to add the cmake options to the targets as well, it is a much better way to handle their propagation than relying on package managers to handle it.
