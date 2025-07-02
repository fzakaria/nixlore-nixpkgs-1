From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 14:40:09 +0000
Message-ID: <421104.rc2180241205@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2179888026@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2179888026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2180241205
X-GitHub-Login: MattSturgeon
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

Maybe we can say something like "does it work" instead of talking about the artifact?

To me, artifact makes sense in the context of a derivation that outputs something, but doesn't _really_ make sense for the other examples. Especially `lib` functions, which IMO are not really artifacts and don't really produce artifacts.

However _all_ examples have some form of functionality; building/running, module evaluates and produces expected config, lib function evaluates and has passing unit tests, etc.

Perhaps we could iterate on this to get something reasonable:

> 3. Whether it works and (if relevant) produces working executables

> 3. Whether it functions and (if relevant) produces functioning output

> 3. It works and (if relevant) produces working build artifacts

> 3. Whether it functions correctly and (if relevant) produces functioning packages


_EDIT: or replace "working"/"functioning" in my examples here with simply "good" as per your current wording_

?

Again, not really blocking this PR.
