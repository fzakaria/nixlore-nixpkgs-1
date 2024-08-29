From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjodycode: fix on darwin by adding fixDarwinDylibNames
Date: Thu, 29 Aug 2024 04:56:46 +0000
Message-ID: <336534.rc1735567998@nixpkgs.nixlore.dev>
In-Reply-To: <336534.rc1735501890@nixpkgs.nixlore.dev>
References: <336534@nixpkgs.nixlore.dev> <336534.rc1735501890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336534#discussion_r1735567998
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjodycode/default.nix b/pkgs/development/libraries/libjodycode/default.nix
> @@ -32,8 +35,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Shared code used by several utilities written by Jody Bruchon";
>      homepage = "https://github.com/jbruchon/libjodycode";
> -    changelog = "https://github.com/jbruchon/libjodycode/blob/${src.rev}/CHANGES.txt";
> +    changelog = "https://github.com/jbruchon/libjodycode/blob/${finalAttrs.src.rev}/CHANGES.txt";

https://codeberg.org/jbruchon/libjodycode/src/branch/master/CHANGES.txt
