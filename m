From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 22:45:44 +0000
Message-ID: <332495.c2270045365@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2270045365
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m afraid Chromium’s build system continues to confound me. I can’t figure out what the logic is that causes `chromium/build/linux/unbundle/ffmpeg.gn` to be used on Linux (if it even is), and there’s a `remove_bundled_libraries.py` script in there that nothing at all seems to reference. Maybe I’m barking up the wrong tree as pertains to FFmpeg…
