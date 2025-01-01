From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xzoom: fix gcc-14
Date: Wed, 01 Jan 2025 12:40:01 +0000
Message-ID: <369803.c2566992613@nixpkgs.nixlore.dev>
In-Reply-To: <369803@nixpkgs.nixlore.dev>
References: <369803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369803#issuecomment-2566992613
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 369803`
> 
> ### `x86_64-linux`
> ⏩ 94 packages marked as broken and skipped:
> ⏩ 1 package blacklisted:
> ❌ 79 packages failed to build:
> ✅ 621 packages built:

@lucasew thanks for running nixpkgs review but this doesn't appear to match this PR. off all these packages, the only one that gets rebuild when xzoom changes is xzoom.-- the GHA rebuild count only lists `xzoom` in the rebuilds.
