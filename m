From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add patchutils to nativeBuildInputs
Date: Wed, 03 Jul 2024 15:41:11 +0000
Message-ID: <323824.rc1664404709@nixpkgs.nixlore.dev>
In-Reply-To: <323824.rc1661509257@nixpkgs.nixlore.dev>
References: <323824@nixpkgs.nixlore.dev> <323824.rc1661509257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323824#discussion_r1664404709
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/tests.nix b/pkgs/build-support/fetchpatch/tests.nix
> @@ -7,7 +7,7 @@ in
>  {
>    simple = testers.invalidateFetcherByDrvHash fetchpatch {
>      url = "https://github.com/facebook/zstd/pull/2724/commits/e1f85dbca3a0ed5ef06c8396912a0914db8dea6a.patch";
> -    sha256 = if isFetchpatch2 then "sha256-01BrkHLye4KOdqCw3tv7AJzIF6578pl2fl270TJFTmw=" else "sha256-PuYAqnJWAE+L9bsroOnnBGJhERW8LHrGSLtIEkKU9vg=";
> +    sha256 = if isFetchpatch2 then "sha256-w4yU0wt64d0WkuBQPeGf8vn5TH6qSBJvNIgka9QK+/Q=" else "sha256-PuYAqnJWAE+L9bsroOnnBGJhERW8LHrGSLtIEkKU9vg=";

Since there is a Nixpkgs issue already, I assume it’s not a blocker for this PR?
