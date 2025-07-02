From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 13:59:54 +0000
Message-ID: <421104.rc2180143233@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2179888026@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2179888026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2180143233
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +642,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> +Committers typically assess three aspects:
>  
> -1. Whether the change's intention is necessary and desirable
> -2. Whether the code quality of your changes is good
> -3. Whether the artefacts produced by the code are good
> +1. Whether the change's intention is necessary and desirable.
> +2. Whether the code quality of your changes is good.
> +3. Whether the produced artifacts are good.

For a package, the artifact would be the result of the build. Does the build even work? Do the produced binaries work? etc.

For a NixOS module, this is different.

For a new function in `lib` - entirely different, again.

I think this is what is meant with "artifacts". Aka the "result of what the code *does*".

For me, the distinction is not between patch/diff and final/merged, but more along the lines of what our lint + eval workflows do (this would be code quality) and what ofborg builds, running automated and manual tests etc. do (that's artifact stuff).
