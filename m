From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 13:55:05 +0000
Message-ID: <424639.rc2205011866@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205011866
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

@gepbird this is all a bit overwhelming, looking forward to your support :)

- I've added myself to the maintainers list.
- I've upgraded the package to 1.103.0

I understand the r-ryantm bot is supposed to do the updates, and was probably waiting for this PR to be merged before suggesting another PR.
It's unclear though why there are 4 pending checks and what was needed to get these checks to run.
In [my PR](https://github.com/NixOS/nixpkgs/pull/425104), I have a big checklist to go through, will try to understand what I need to do in order to check them.
