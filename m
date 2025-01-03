From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 02:19:55 +0000
Message-ID: <370445.rc1901422279@nixpkgs.nixlore.dev>
In-Reply-To: <370445.r2528483508@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev> <370445.r2528483508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#discussion_r1901422279
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-interactive-rebase-tool/package.nix b/pkgs/by-name/gi/git-interactive-rebase-tool/package.nix
> @@ -22,7 +21,6 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
>      libiconv
> -    apple-sdk_11

libiconv can be removed too.
