From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-modules: 0.20.2 -> 0.21.1
Date: Sun, 15 Dec 2024 13:44:38 +0000
Message-ID: <365077.rc1885710154@nixpkgs.nixlore.dev>
In-Reply-To: <365077.patch.6898e5e1c80f@nixpkgs.nixlore.dev>
References: <365077@nixpkgs.nixlore.dev> <365077.patch.6898e5e1c80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365077#discussion_r1885710154
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-modules/package.nix b/pkgs/by-name/ca/cargo-modules/package.nix
> @@ -2,26 +2,20 @@
>    lib,
>    rustPlatform,
>    fetchFromGitHub,
> -  stdenv,
> -  darwin,
> +  versionCheckHook,
>  }:
> -

(Try not to delete empty lines with unclear meaning)
