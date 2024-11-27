From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: backport upstream fix for static builds
Date: Wed, 27 Nov 2024 07:04:59 +0000
Message-ID: <359466.rc1860044095@nixpkgs.nixlore.dev>
In-Reply-To: <359466.rc1859774762@nixpkgs.nixlore.dev>
References: <359466@nixpkgs.nixlore.dev> <359466.rc1859774762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359466#discussion_r1860044095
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

I'm having default replies enabled in GitHub so that I can do reviews faster, this is why. I'm pretty well aware that you're a long time contributor, and you should not feel offended by this message. I was on the phone (just like now) and it was easier for me to use a default reply. That said, a comment mentioning if the patch should be removed at the next bump would definitely help. Also, I approved the PR without requiring change, meaning that it was not a blocking point. Hope no hard feelings?
