From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jigasi: 1.1-311-g3de47d0 -> 1.1-374-g0ab957c, fix build
Date: Tue, 25 Mar 2025 19:35:26 +0000
Message-ID: <393176.c2752328130@nixpkgs.nixlore.dev>
In-Reply-To: <393176@nixpkgs.nixlore.dev>
References: <393176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393176#issuecomment-2752328130
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393176`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jigasi

---

Also manually run `nix-build -A jigasi.passthru.tests.single-node-smoke-test` and it passed (not sure if anything else will run it, as it depends on `jitsi-meets` that it is marked as insecure)
