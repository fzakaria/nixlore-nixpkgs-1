From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacc: make deterministic and clean up
Date: Mon, 08 Jan 2024 10:46:13 +0000
Message-ID: <278577.rc1444436163@nixpkgs.nixlore.dev>
In-Reply-To: <278577.patch.45f234686c02@nixpkgs.nixlore.dev>
References: <278577@nixpkgs.nixlore.dev> <278577.patch.45f234686c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278577#discussion_r1444436163
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/javacc/default.nix b/pkgs/development/tools/parsing/javacc/default.nix
> @@ -1,39 +1,64 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, ant
> +, jdk
> +, jre
> +, makeWrapper
> +, canonicalize-jars-hook

nit: could alphabetize these better
