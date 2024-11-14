From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Thu, 14 Nov 2024 12:34:23 +0000
Message-ID: <346277.c2476243316@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2476243316
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be inclined to merge this as is, but when building some of the aarch64-linux packages touched by this PR it fails for me with ``failed to build app: Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.``.

I don't have an actual arm builder. I use binfmt.emulatedSystems, so that might be the issue here?
