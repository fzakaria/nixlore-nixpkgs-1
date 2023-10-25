From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:25:42 +0000
Message-ID: <263375.rc1372231456@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372211573@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372211573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372231456
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benchexec/package.nix b/pkgs/by-name/be/benchexec/package.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +, libseccomp
> +, nixosTests
> +}:
> +python3.pkgs.buildPythonApplication rec {

OK, will move them.
