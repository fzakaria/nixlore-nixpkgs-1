From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msgpack-cxx: 6.1.1 -> 7.0.0
Date: Sat, 28 Dec 2024 16:15:06 +0000
Message-ID: <353400.r2524761919@nixpkgs.nixlore.dev>
In-Reply-To: <353400@nixpkgs.nixlore.dev>
References: <353400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353400#pullrequestreview-2524761919
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353400`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- foundationdb (foundationdb71)
- foundationdb.debug (foundationdb71.debug)
- foundationdb.dev (foundationdb71.dev)
- foundationdb.lib (foundationdb71.lib)
- foundationdb.pythonsrc (foundationdb71.pythonsrc)
- python312Packages.foundationdb71
- python312Packages.foundationdb71.dist
- python313Packages.foundationdb71
- python313Packages.foundationdb71.dist
- stalwart-mail

  :white_check_mark: 6 packages built:

- jami
- msgpack-cxx
- opendht
- opendht.dev
- opendht.lib
- opendht.man

FoundationDB failure is an existing failure that’s IIRC a GCC 14 thing that I have a patch for locally; I’ll get it sent out.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
