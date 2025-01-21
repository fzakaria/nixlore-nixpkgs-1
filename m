From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: 2.8.0 -> 2.9.0
Date: Tue, 21 Jan 2025 01:13:31 +0000
Message-ID: <375384.rc1922950762@nixpkgs.nixlore.dev>
In-Reply-To: <375384.patch.263d4797f149@nixpkgs.nixlore.dev>
References: <375384@nixpkgs.nixlore.dev> <375384.patch.263d4797f149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375384#discussion_r1922950762
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -44,6 +45,7 @@ rustPlatform.buildRustPackage {
>        dbus
>        openssl
>        zstd
> +      bzip2

> added bzip since it is needed since 2.7.0

https://github.com/russellbanks/Komac/commit/727cf3b7fa88a2d9161029d8226f064015268631#diff-2e9d962a08321605940b5a657135052fbcef87b5e360662bb527c96d9a615542R33

Yeah, the bzip dependency was added in this commit. However, the nixpkgs build succeeded in 2.8.0 without this buildInputs. I don't know why 🤔
