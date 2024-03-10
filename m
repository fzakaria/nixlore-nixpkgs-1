From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.109.0 -> 1.114.0
Date: Sun, 10 Mar 2024 14:42:01 +0000
Message-ID: <292611.c1987255986@nixpkgs.nixlore.dev>
In-Reply-To: <292611@nixpkgs.nixlore.dev>
References: <292611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292611#issuecomment-1987255986
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will try to do this and see how it goes. Never used binfmt but looks promising!

You'll be able to run the native AArch64 build using `nix build .#legacyPackages.aarch64-linux.pulsar` through binfmt/qemu.

Do not be alarmed if it crashes due to a GPU/Graphics failure on startup (that's because QEMU), but at least it should tell you if Pulsar successfully build
