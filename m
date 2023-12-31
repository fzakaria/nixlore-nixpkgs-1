From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 11:11:46 +0000
Message-ID: <277811.r1799638940@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#pullrequestreview-1799638940
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the main profile is a GUI application, a desktop item would be nice.

See [`copyDesktopItems`](https://github.com/NixOS/nixpkgs/blob/cbe281abe4c8f44f6f3995ddbd8065ad6db3ef01/pkgs/build-support/setup-hooks/copy-desktop-items.sh#L3-L20) and [`makeDesktopItem`](https://github.com/NixOS/nixpkgs/blob/cbe281abe4c8f44f6f3995ddbd8065ad6db3ef01/pkgs/build-support/make-desktopitem/default.nix#L3-L6).

Might require converting `bin/profiler.ico` to a PNG.
