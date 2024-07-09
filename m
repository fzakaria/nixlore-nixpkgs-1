From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darling-dmg: 1.0.4+git20200427 -> 1.0.4-unstable-2023-07-26
Date: Tue, 09 Jul 2024 14:37:18 +0000
Message-ID: <323877.c2217906634@nixpkgs.nixlore.dev>
In-Reply-To: <323877@nixpkgs.nixlore.dev>
References: <323877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323877#issuecomment-2217906634
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a FUSE filesystem for opening a native macOS file format. It’s unclear why you would want to run it on macOS. macFUSE does appear to be packaged and aliased to `fuse`, but it requires a kernel module and stuff, so I don’t know if our packaging is really working and up to date and how you’d use it if so.

If anyone really wants to test it they probably need to [install the non‐free parts of macFUSE from upstream](https://osxfuse.github.io).
