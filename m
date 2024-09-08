From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.22.0 -> 7.22.2, -aarch64: 7.19.0 -> 7.20.0
Date: Sun, 08 Sep 2024 00:58:56 +0000
Message-ID: <338944.c2336500410@nixpkgs.nixlore.dev>
In-Reply-To: <338944@nixpkgs.nixlore.dev>
References: <338944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338944#issuecomment-2336500410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you’re on NixOS, you can just set `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`, or I think you could also do `pkgsCross.aarch64-multiplatform.signal-desktop.src` since it’s a FOD, but it might have to build a lot, not sure. (Probably not that much, actually.)

You could also request an account on the [AArch64 community builder](https://github.com/NixOS/aarch64-build-box) by sending a PR.
