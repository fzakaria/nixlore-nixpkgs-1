From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.0.1 -> 1.1
Date: Fri, 03 May 2024 20:54:36 +0000
Message-ID: <306490.rc1589716998@nixpkgs.nixlore.dev>
In-Reply-To: <306490.rc1577665587@nixpkgs.nixlore.dev>
References: <306490@nixpkgs.nixlore.dev> <306490.rc1577665587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306490#discussion_r1589716998
X-GitHub-Login: felixsinger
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

I usually make a WIP (like this one) patch as soon as I know there is an update coming. So I pick the most recent commit from time to time and push it, so that people and myself can test.

Version 1.1 just got officially released and I've updated this patch to the corresponding commit.
