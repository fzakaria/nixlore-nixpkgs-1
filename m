From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_26: fix cross
Date: Sun, 30 Mar 2025 22:39:16 +0000
Message-ID: <393530.c2764780707@nixpkgs.nixlore.dev>
In-Reply-To: <393530@nixpkgs.nixlore.dev>
References: <393530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393530#issuecomment-2764780707
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 `.override` only works on a single package at a time, which is a problem. I'm adding an alternative here
- https://github.com/NixOS/nixpkgs/pull/394744

When merged, `.appendPatches` and the new `.overrideScope` should be usable in any order.
