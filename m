From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {qt5,qt6}.qtwebengine: add patches for FFmpeg 7
Date: Sun, 28 Jul 2024 23:40:12 +0000
Message-ID: <330648.c2254691419@nixpkgs.nixlore.dev>
In-Reply-To: <330648@nixpkgs.nixlore.dev>
References: <330648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330648#issuecomment-2254691419
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt6.qtwebengine` finished on the builder so I’m marking this as ready. The `nixpkgs-review` run is still going, but I don’t remember having any FFmpeg linking mismatch issues or the like last time so I doubt there’ll be any this time either.

I don’t have a great setup for testing non‐headless Linux applications right now, so if someone could try a browser with Qt 5 and Qt 6 and play a YouTube video and do a WebRTC call or something that’d be great. (But these patches are relatively trivial changes from upstream Chromium and Arch is already shipping them, so I would be surprised if there were any problems.)
