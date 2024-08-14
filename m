From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Wed, 14 Aug 2024 22:10:38 +0000
Message-ID: <333951.rc1717604576@nixpkgs.nixlore.dev>
In-Reply-To: <333951@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1717604576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart-sass/package.nix b/pkgs/by-name/da/dart-sass/package.nix
> @@ -85,6 +85,7 @@ buildDartApplication rec {
>      description = "Reference implementation of Sass, written in Dart";
>      mainProgram = "sass";
>      license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

Split this mod in another PR or commit
