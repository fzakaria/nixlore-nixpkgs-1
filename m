From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Mon, 13 May 2024 08:12:54 +0000
Message-ID: <311004.c2106925057@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2106925057
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea.
In the changelog, I see a lot of mentions of Rust, so I was wondering if adding `gst-plugins-rs` would do something.
Unfortunately, the 32 bit version of it isn't cached, and it takes hours to compile, so because you are using a 64 bit game, I ask you to test this (where I disabled 32 bit support):
```
nix run github:SuperSamus/nixpkgs/bottles-gstreamer-test#bottles
```
