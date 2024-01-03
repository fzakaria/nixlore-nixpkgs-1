From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Wed, 03 Jan 2024 23:15:05 +0000
Message-ID: <278142.rc1441079044@nixpkgs.nixlore.dev>
In-Reply-To: <278142.rc1439473546@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.rc1439473546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1441079044
X-GitHub-Login: AndersonTorres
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

https://github.com/NixOS/nixpkgs/pull/278142#issuecomment-1873501290

> I would like you to refrain from issuing stylistic reviews and leave this to the outcome of https://github.com/NixOS/rfcs/pull/166.

(Unfortunately the RFC does not apply to Bash code, but whatever.)
