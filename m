From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-rs: Cannot find Git revision
Date: Tue, 18 Mar 2025 06:28:56 +0000
Message-ID: <390652.c2731823265@nixpkgs.nixlore.dev>
In-Reply-To: <390652@nixpkgs.nixlore.dev>
References: <390652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390652#issuecomment-2731823265
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone whose system is broken due to this, I maintain a package for niri that currently works: https://github.com/sodiboo/niri-flake/commit/4d0ba35e3301c1adbf468fa60d0b1aa67be07572. `github:sodiboo/niri-flake#niri-stable` should be a drop-in replacement for `nixpkgs#niri`. just make sure to load via the overlay to ensure mesa doesn't shit itself.

theoretically this same fix could be merged into nixpkgs, but given the delay in propagating merged PRs in nixpkgs I think it's likely to not even reach users before the repo is back.
