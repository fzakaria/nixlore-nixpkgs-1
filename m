From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/javascript: fix example usage of yarn hooks
Date: Sun, 29 Sep 2024 07:32:17 +0000
Message-ID: <345201.rc1779961926@nixpkgs.nixlore.dev>
In-Reply-To: <345201.rc1779815252@nixpkgs.nixlore.dev>
References: <345201@nixpkgs.nixlore.dev> <345201.rc1779815252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345201#discussion_r1779961926
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -541,7 +541,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    yarnOfflineCache = fetchYarnDeps {
>      yarnLock = finalAttrs.src + "/yarn.lock";
> -    hash = "sha256-mo8urQaWIHu33+r0Y7mL9mJ/aSe/5CihuIetTeDHEUQ=";
> +    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

> Maybe this should be different from `src.hash`? or not changed.

It doesn't matter that much :)
