From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genpass: add missing zlib dependency
Date: Tue, 31 Dec 2024 02:38:38 +0000
Message-ID: <369535.rc1899886770@nixpkgs.nixlore.dev>
In-Reply-To: <369535.rc1899880206@nixpkgs.nixlore.dev>
References: <369535@nixpkgs.nixlore.dev> <369535.rc1899880206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369535#discussion_r1899886770
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/genpass/default.nix b/pkgs/tools/security/genpass/default.nix
> @@ -23,6 +24,7 @@ rustPlatform.buildRustPackage rec {
>      CoreFoundation
>      libiconv
>      Security
> +    zlib

ah cool! will fixup - thanks for the callouts!
