From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 18:51:51 +0000
Message-ID: <356468.rc1850826523@nixpkgs.nixlore.dev>
In-Reply-To: <356468.patch.c66e65cb2ea8@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.patch.c66e65cb2ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850826523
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

Well, you can use SemVer to keep track of changes over the Python code.
