From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: switch to apple-sdk_11
Date: Tue, 12 Nov 2024 11:12:53 +0000
Message-ID: <355344.rc1837921214@nixpkgs.nixlore.dev>
In-Reply-To: <355344.rc1837677429@nixpkgs.nixlore.dev>
References: <355344@nixpkgs.nixlore.dev> <355344.rc1837677429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355344#discussion_r1837921214
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub
>  , cmake
>  , brotli, libev, nghttp3, quictls
> -, CoreServices
> +, apple-sdk_15

Build failed on x86_64-darwin with the same error of https://github.com/NixOS/nixpkgs/issues/354435.
