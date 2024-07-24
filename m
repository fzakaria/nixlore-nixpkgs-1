From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Wed, 24 Jul 2024 04:53:19 +0000
Message-ID: <315411.c2246868269@nixpkgs.nixlore.dev>
In-Reply-To: <315411@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#issuecomment-2246868269
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the prevalence of `trim` to begin with?
> 
> In the sense of: "all these lines of code in Nixpkgs are mere applications of trim".

https://github.com/NixOS/nixpkgs/blob/4eb44db1f53f2cc57330a929d8e27fcd4d73f383/lib/strings.nix#L1060 `toInt` and friends all try to implement trim

https://github.com/NixOS/nixpkgs/blob/4eb44db1f53f2cc57330a929d8e27fcd4d73f383/lib/strings.nix#L1174 is more of a trimEnd, but still

Also, I'd want to trim option descriptions in some cases (especially for `mkEnableOption`).
