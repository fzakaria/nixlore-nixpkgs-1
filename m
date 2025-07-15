From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Tue, 15 Jul 2025 07:53:09 +0000
Message-ID: <422308.rc2206719937@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2188359415@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2188359415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2206719937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "lexbor";
> +  version = "2.4.0";

Probably best to move it to a separate PR, then. For example, it is unclear if we should package it as [a single library or one package per library](https://github.com/lexbor/lexbor#single-or-separately).
