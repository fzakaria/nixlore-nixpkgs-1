From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumbpipe: fix `checkPhase` with `sandbox=relaxed` on Darwin
Date: Sun, 23 Mar 2025 10:01:43 +0000
Message-ID: <386900.c2746124131@nixpkgs.nixlore.dev>
In-Reply-To: <386900@nixpkgs.nixlore.dev>
References: <386900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386900#issuecomment-2746124131
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 386900`
> ### `aarch64-darwin`
> ❌ 1 package failed to build:

Apologies, this is with `sandbox` not relaxed - Going to resolve that an re-run
