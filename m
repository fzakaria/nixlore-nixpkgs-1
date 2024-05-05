From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: init at 0.1.9-unstable-2024-04-01
Date: Sun, 05 May 2024 20:07:03 +0000
Message-ID: <309342.rc1590401208@nixpkgs.nixlore.dev>
In-Reply-To: <309342.rc1590394166@nixpkgs.nixlore.dev>
References: <309342@nixpkgs.nixlore.dev> <309342.rc1590394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309342#discussion_r1590401208
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pytr";
> +  version = "2024-04-01-843ba36";

Thank you, wasn't able to find this.
