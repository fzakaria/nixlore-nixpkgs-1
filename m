From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] {tor,mullvad}-browser: add missing libGL required for wayland
Date: Sun, 26 Nov 2023 14:05:26 +0000
Message-ID: <270140.r1749351035@nixpkgs.nixlore.dev>
In-Reply-To: <270140@nixpkgs.nixlore.dev>
References: <270140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270140#pullrequestreview-1749351035
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Uses a hardware graphics renderer now instead of the SW fallback.

Result of `nixpkgs-review pr 270140` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mullvad-browser
- tor-browser

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
