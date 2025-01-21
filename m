From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: 2.8.0 -> 2.9.0
Date: Tue, 21 Jan 2025 01:33:41 +0000
Message-ID: <375384.rc1922959900@nixpkgs.nixlore.dev>
In-Reply-To: <375384.rc1922950762@nixpkgs.nixlore.dev>
References: <375384@nixpkgs.nixlore.dev> <375384.rc1922950762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375384#discussion_r1922959900
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -44,6 +45,7 @@ rustPlatform.buildRustPackage {
>        dbus
>        openssl
>        zstd
> +      bzip2

bzip2 crate builds bzip2 from source if it is not available on the system.
