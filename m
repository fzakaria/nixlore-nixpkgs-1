From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: apply AUR patch that fixes build on GCC 13
Date: Sat, 10 Feb 2024 21:11:52 +0000
Message-ID: <283791.c1937156092@nixpkgs.nixlore.dev>
In-Reply-To: <283791@nixpkgs.nixlore.dev>
References: <283791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283791#issuecomment-1937156092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfrischknecht i think just stating that the build was broken prior to the gcc13 fix and marking aarch64-darwin as broken due to the unit test failures is fine. i guess, really, just acknowledging the failure and stating that this change is still a step in the right direction -- eg: nixpkgs is better with than without this change -- seems fine too. 

```nix
meta {
[...]
# unit test failures
broken = stdenv.isDarwin && stdenv.isAarch64;
[...]
```
