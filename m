From: "neuschaefer" <neuschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.0.1 -> 1.1
Date: Wed, 24 Apr 2024 10:30:40 +0000
Message-ID: <306490.rc1577665587@nixpkgs.nixlore.dev>
In-Reply-To: <306490.patch.0150af1a6cc4@nixpkgs.nixlore.dev>
References: <306490@nixpkgs.nixlore.dev> <306490.patch.0150af1a6cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306490#discussion_r1577665587
X-GitHub-Login: neuschaefer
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
> +    rev = "20dc8e2c0e04b06db2cc6a3b9072917bff11bee5";

This is not the [p1.1 tag](https://review.sourcearcade.org/plugins/gitiles/flashprog/+/refs/tags/p1.1), but an untagged later commit, that seems to be the starting point for the 1.1.x branch (without any functional difference though, AFAICS). What's the reason for that?
