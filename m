From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Tue, 02 Jan 2024 18:46:42 +0000
Message-ID: <278142.rc1439720920@nixpkgs.nixlore.dev>
In-Reply-To: <278142.rc1439473546@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.rc1439473546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1439720920
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlelf/package.nix b/pkgs/by-name/sq/sqlelf/package.nix
> @@ -0,0 +1,62 @@
> +{ lib
> +, stdenv
> +, python3Packages
> +, fetchPypi
> +
> +# ls and cat binaries are referenced in tests

I think the comment is helpful FWIW
