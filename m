From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add patchutils to nativeBuildInputs
Date: Mon, 01 Jul 2024 20:29:25 +0000
Message-ID: <323824.rc1661509257@nixpkgs.nixlore.dev>
In-Reply-To: <323824.patch.32b51c33521a@nixpkgs.nixlore.dev>
References: <323824@nixpkgs.nixlore.dev> <323824.patch.32b51c33521a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323824#discussion_r1661509257
X-GitHub-Login: Artturin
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

It's not cached, so I can't check the diff :/ could be https://github.com/NixOS/nixpkgs/issues/257446 as only fetchpatch2 fails while the older version which doesn't include the diff command doesn't fail

![image](https://github.com/NixOS/nixpkgs/assets/56650223/83b80895-2ec2-4aa7-8e0d-334ecb0f1d11)
