From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 19:14:57 +0000
Message-ID: <356468.rc1850852975@nixpkgs.nixlore.dev>
In-Reply-To: <356468.rc1850826523@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.rc1850826523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850852975
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -3,10 +3,12 @@
> [...]
>    python3,
> +  runCommand,
>    withNgSuffix ? true,
>  }:
> -python3.pkgs.buildPythonApplication {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "nixos-rebuild-ng";
>    version = "0.0.0";

OK.
