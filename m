From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-trim: add missing zlib dependency
Date: Tue, 31 Dec 2024 02:38:45 +0000
Message-ID: <369536.rc1899886835@nixpkgs.nixlore.dev>
In-Reply-To: <369536.rc1899886289@nixpkgs.nixlore.dev>
References: <369536@nixpkgs.nixlore.dev> <369536.rc1899886289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369536#discussion_r1899886835
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-trim/default.nix b/pkgs/applications/version-management/git-trim/default.nix
> @@ -46,6 +47,7 @@ rustPlatform.buildRustPackage rec {
>        IOKit
>        CoreFoundation
>        Security
> +      zlib

ah cool! will fixup - thanks for the callouts!
