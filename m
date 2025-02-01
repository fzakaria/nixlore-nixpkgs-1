From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)
Date: Sat, 01 Feb 2025 01:21:23 +0000
Message-ID: <378393.c2628659117@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393#issuecomment-2628659117
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds very wrong. How does the modesetting driver crash?

This is a known issue on i915 gpus (which at this point are 15+ years old). You can see the backtrace from startx [here](https://discourse.nixos.org/t/xinit-segfault-unw-get-proc-name-failed-no-unwind-info-found-10-intel-gma-i915-modesetting-does-not-work-have-to-use-xf86videointel/59060) on the NixOS Discourse thread.

Also [here](https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2535831051)
