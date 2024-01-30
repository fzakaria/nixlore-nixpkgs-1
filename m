From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: rename from du-dust
Date: Tue, 30 Jan 2024 02:12:15 +0000
Message-ID: <282233.rc1470501315@nixpkgs.nixlore.dev>
In-Reply-To: <282233.rc1470394650@nixpkgs.nixlore.dev>
References: <282233@nixpkgs.nixlore.dev> <282233.rc1470394650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282233#discussion_r1470501315
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
> @@ -1,22 +1,22 @@
>  { stdenv, lib, fetchFromGitHub, rustPlatform, AppKit, installShellFiles }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "du-dust";
> +  pname = "dust";

Absolutely, you raise a valid point. If necessary, I'm prepared to revert this change.
