From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] noseyparker: add shell completions and manpages
Date: Thu, 03 Jul 2025 11:05:18 +0000
Message-ID: <422012.c3031858097@nixpkgs.nixlore.dev>
In-Reply-To: <422012@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012#issuecomment-3031858097
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have an `aarch64-linux` device, and I tested it on GitHub Actions. Is there a flaky test? Would it be better to skip it for this PR?

It built successfully on my Raspberry Pi.

EDIT:  cross `nix-build -A pkgsCross.aarch64-multiplatform.noseyparker` doesn't seem to work, but the error is in an earlier crate in the build and should therefore be unrelated: `error: failed to run custom build command for vectorscan-rs-sys v0.0.5`
