From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.{importCargoLock, fetchCargoVendor}: remove broken symlinks before copying tree
Date: Fri, 28 Feb 2025 19:23:49 +0000
Message-ID: <379049.c2691389654@nixpkgs.nixlore.dev>
In-Reply-To: <379049@nixpkgs.nixlore.dev>
References: <379049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379049#issuecomment-2691389654
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I would really prefer if all of this is refactored into Python code. We are already having a lot of inline Python snippets.

https://github.com/NixOS/nixpkgs/blob/a057bd5b0c16cf8a43a75330db0961a90a2ce19d/pkgs/build-support/rust/import-cargo-lock.nix#L166-L225
