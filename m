From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Thunderbird: 132.0.1 -> 133.0; 128.4.3esr -> 128.5.1esr
Date: Tue, 10 Dec 2024 02:40:47 +0000
Message-ID: <363773.c2530106489@nixpkgs.nixlore.dev>
In-Reply-To: <363773@nixpkgs.nixlore.dev>
References: <363773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363773#issuecomment-2530106489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both aarch64-darwin builds abort the execution in the sandbox with sigtrap.

```
Running phase: installCheckPhase
/nix/store/pa9ix1mlf68k4pb9q796482yfrv814h4-stdenv-darwin/setup: line 1723:  5403 Abort trap: 6           
"$bindir/thunderbird" --version
```
