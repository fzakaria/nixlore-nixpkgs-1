From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labelbox: 6.6.0 -> 6.10.0
Date: Tue, 20 May 2025 19:05:53 +0000
Message-ID: <407797.c2895514765@nixpkgs.nixlore.dev>
In-Reply-To: <407797@nixpkgs.nixlore.dev>
References: <407797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407797#issuecomment-2895514765
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you enable networking for sandboxing darwin by adding:
> 
> ```
> __darwinAllowLocalNetworking = true;
> ```
> 
> Not a blocker as sandbox is relaxed by default on darwin

Done. Doesn't seem to be needed (tests pass without, on Darwin) but it doesn't hurt.
