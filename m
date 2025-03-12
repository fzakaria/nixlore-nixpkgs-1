From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Wed, 12 Mar 2025 13:00:59 +0000
Message-ID: <389211.c2717811743@nixpkgs.nixlore.dev>
In-Reply-To: <389211@nixpkgs.nixlore.dev>
References: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211#issuecomment-2717811743
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would appreciate any input regarding tests, there don't seem to be any LKL-specific ones, and nftables validation seems to work fine on `x86_64-linux` and `aarch64-linux` ~~(`i686-linux` segfaults, but that might have other causes, maintainers decision on whether that is a blocker for this PR)~~ and `i686-linux`.
