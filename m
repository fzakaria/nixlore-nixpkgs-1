From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: do not log /etc/os-release read error
Date: Sun, 22 Jun 2025 14:02:12 +0000
Message-ID: <415392.c2994232133@nixpkgs.nixlore.dev>
In-Reply-To: <415392@nixpkgs.nixlore.dev>
References: <415392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415392#issuecomment-2994232133
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 415392` Commit: `21cd9802d6b4b380fd2a349060837615b09033f1`
> ### `x86_64-linux`
> ❌ 6 packages failed to build:
> 
>     * expidus.calculator
> 
>     * expidus.calculator.debug
> 
>     * expidus.calculator.pubcache
> 
>     * expidus.file-manager
> 
>     * expidus.file-manager.debug
> 
>     * expidus.file-manager.pubcache
> 
> 
> ✅ 150 packages built:

I'm trying to build `expidus.calculator` to figure out if its failure is related to this PR.
