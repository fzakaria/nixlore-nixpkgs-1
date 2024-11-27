From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: backport upstream fix for static builds
Date: Wed, 27 Nov 2024 10:46:43 +0000
Message-ID: <359466.rc1860435962@nixpkgs.nixlore.dev>
In-Reply-To: <359466.rc1859774762@nixpkgs.nixlore.dev>
References: <359466@nixpkgs.nixlore.dev> <359466.rc1859774762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359466#discussion_r1860435962
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-1dG11Q7kotDReHW8aua9an1bNNlVfqhHo5+uxTH6qgo=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Point taken, you're right. To avoid the issue in the future, I'll refrain myself from reviewing from my phone and wait to be fully woken up before doing a review :)
Feel free to commit this PR, it was not a blocking point at all for me.
