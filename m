From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 18:23:29 +0000
Message-ID: <332495.c2269649706@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269649706
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, there’s a `chromium/build/linux/unbundle/ffmpeg.gn` that presumably needs duplicating over in the macOS stuff. I’ll try and get a PR up tonight if it seems to work.
