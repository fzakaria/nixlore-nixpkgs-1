From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp, darwin.linux-builder: fix DNS resolution using libslirp on MacOS
Date: Wed, 30 Apr 2025 22:45:04 +0000
Message-ID: <398952.c2843598406@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952#issuecomment-2843598406
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux: qemu_xen is broken; python313Packages.guestfs too.
aarch64-linux: python313Packages.guestfs is broken; tests.devShellTools.nixos fails in my rosetta-builder, will retry on a native machine.
aarch64-darwin: not sure why darwin.linux-builder-x86_64 failed; `nix build` worked; re-running nixpkgs-review.
