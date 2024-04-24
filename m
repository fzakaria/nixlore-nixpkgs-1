From: "neuschaefer" <neuschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.0.1 -> 1.1
Date: Wed, 24 Apr 2024 12:11:23 +0000
Message-ID: <306490.rc1577777254@nixpkgs.nixlore.dev>
In-Reply-To: <306490.rc1577665587@nixpkgs.nixlore.dev>
References: <306490@nixpkgs.nixlore.dev> <306490.rc1577665587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306490#discussion_r1577777254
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

> When released there will be an tag v1.1 which will indicate the released commit. The tag p1.1 indicates where the branch of happened. See the history for v1.0 as reference: https://review.sourcearcade.org/plugins/gitiles/flashprog/+log/2ca11f9a4101ea230081d448ab2b570425b7f0bd

I've tried to document the branching and release policy upstream: https://review.sourcearcade.org/c/flashprog/+/127/1/README
