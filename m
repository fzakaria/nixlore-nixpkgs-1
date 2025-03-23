From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.22.1 -> 0.25.0
Date: Sun, 23 Mar 2025 09:23:07 +0000
Message-ID: <392288.c2746109287@nixpkgs.nixlore.dev>
In-Reply-To: <392288@nixpkgs.nixlore.dev>
References: <392288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392288#issuecomment-2746109287
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 392288`
> ### `aarch64-darwin`
> ❌ 1 package failed to build:
> 
>     * immich-go

FWIW the fail was caused during the checks phase, on `TestCall/happy_path` which was attempting to use a network port - I'd assume this fails within sandboxed settings always?
