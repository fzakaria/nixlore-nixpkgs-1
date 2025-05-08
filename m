From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.2.3 -> 10.0.0
Date: Thu, 08 May 2025 16:23:50 +0000
Message-ID: <402769.c2863626030@nixpkgs.nixlore.dev>
In-Reply-To: <402769@nixpkgs.nixlore.dev>
References: <402769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402769#issuecomment-2863626030
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is now just waiting for somebody to test it builds on Darwin.

I was able to build it after rebasing your branch onto nixpkgs/staging. Before that, `nix build` was trying to rebuild dependencies like bison and openssl (I guess they were somehow never build for the commit you branched off from).

The binaries seem to be working fine, at least I was able to run a headless NixOS VM using `qemu-system-aarch64`.
