From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: 0.4.2 -> 0.6.0
Date: Thu, 02 May 2024 12:27:54 +0000
Message-ID: <308506.rc1587551208@nixpkgs.nixlore.dev>
In-Reply-To: <308506.patch.bf056df8071e@nixpkgs.nixlore.dev>
References: <308506@nixpkgs.nixlore.dev> <308506.patch.bf056df8071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308506#discussion_r1587551208
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -8,14 +8,14 @@ let
>    pname = "asm-lsp";
>    version = "0.4.2";
>  in
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {
>    inherit pname version;

Version needs to be updated to `asm-lsp-yyyy-mm-dd-unstable` if you insist on building from an untagged commit
