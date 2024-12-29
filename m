From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Sun, 29 Dec 2024 19:05:36 +0000
Message-ID: <367229.c2564814618@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2564814618
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting in the work. I was looking into this myself and got stuck on how CMake and cargo interact. It was surprisingly elegant.

Considering the scope of 3.7.1 -> 4, would it make sense to keep 3.7.1 around until a (couple?) 4.x.x fixing possible regressions? I think we could get 4 merged sooner if it doesn't replace 3.7.1?

```
[lillecarl@hetzner1] in [☸ default (valkey)]~/C/nixos [🎋 master][!][🐍 v3.12.8][🗀 loaded/allowed][🐚fish]
[20:01:25]❯ echo $FISH_VERSION
4.0b1
```
😄
