From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.0.1 -> 1.1
Date: Sat, 04 May 2024 10:37:15 +0000
Message-ID: <306490.rc1589956817@nixpkgs.nixlore.dev>
In-Reply-To: <306490.patch.0150af1a6cc4@nixpkgs.nixlore.dev>
References: <306490@nixpkgs.nixlore.dev> <306490.patch.0150af1a6cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306490#discussion_r1589956817
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -14,12 +14,12 @@
> [...]
> -  version = "1.0.1";
> +  version = "1.1";
>  
>    src = fetchgit {
>      url = "https://review.sourcearcade.org/flashprog";
> -    rev = "2ca11f9a4101ea230081d448ab2b570425b7f0bd";
> -    hash = "sha256-pm9g9iOJAKnzzY9couzt8RmqZFbIpKcO++zsUJ9o49U=";
> +    rev = "20390c997bf60e5522c35dd041eb19b3c35ac0db";

I would suggest to use the v1.1 tag as a rev here instead as it is more transparent to the user and easier to see that the v1.1 commit is referenced. Besides LGTM.
