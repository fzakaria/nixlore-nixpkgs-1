From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-trim: add missing zlib dependency
Date: Tue, 31 Dec 2024 02:36:04 +0000
Message-ID: <369536.rc1899886289@nixpkgs.nixlore.dev>
In-Reply-To: <369536.patch.c05c30a34e40@nixpkgs.nixlore.dev>
References: <369536@nixpkgs.nixlore.dev> <369536.patch.c05c30a34e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369536#discussion_r1899886289
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-trim/default.nix b/pkgs/applications/version-management/git-trim/default.nix
> @@ -46,6 +47,7 @@ rustPlatform.buildRustPackage rec {
>        IOKit
>        CoreFoundation
>        Security
> +      zlib

https://github.com/NixOS/nixpkgs/pull/369535#discussion_r1899880206. can make zlib unconditional ( and drop IOKit CoreFoundation and Security -- they are no-ops now as they are part of the stdenv)
