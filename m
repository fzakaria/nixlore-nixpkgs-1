From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Sun, 08 Jun 2025 13:48:56 +0000
Message-ID: <402103.c2954089744@nixpkgs.nixlore.dev>
In-Reply-To: <402103@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#issuecomment-2954089744
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builds:
```
nom build .#{,pkgsStatic.,pkgsCross.aarch64-multiplatform{,-musl}.}libx{dmcp,au,cb,11,ext}
```
when cherry-picked on a bit outdated master.

All succeed on my `x86_64-linux` system.
