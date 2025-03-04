From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libzim: Add upstream icu76 compat patch, kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1, libkiwix: 13.1.0 -> 14.0.0
Date: Tue, 04 Mar 2025 16:46:23 +0000
Message-ID: <385849.c2698304797@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849#issuecomment-2698304797
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thankfully kiwix-tools tip builds & runs fine against libkiwix-14.0: <https://github.com/NixOS/nixpkgs/pull/387044>. it's frequently not been the case that `libkiwix` bumps are compatible with both `kiwix` (desktop) and `kiwix-tools` out-of-the-box though: we lucked out here.
