From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svndumpsanitizer: init at 2.0.7
Date: Sun, 21 Jan 2024 05:20:47 +0000
Message-ID: <282398.rc1460720213@nixpkgs.nixlore.dev>
In-Reply-To: <282398.rc1460689459@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev> <282398.rc1460689459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398#discussion_r1460720213
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, gccStdenv
> +, fetchFromGitHub
> +}:
> +
> +gccStdenv.mkDerivation {

I opted for gccStdenv in the initial, upstream Flake just because the upstream readme explicitly called out gcc in its build instructions. I don't have any reason to suspect that clang would _not_ work, I just haven't tested any of the resulting binary's actual functionality.
