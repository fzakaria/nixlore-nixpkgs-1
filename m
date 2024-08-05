From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 17:19:59 +0000
Message-ID: <332495.c2269547628@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269547628
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Unfortunately I don’t fully understand their build system. I can see `webengine-ffmpeg` in `src/buildtools/configure.json` is getting `libav*` from `pkg-config`, which should be working, but I’m failing to trace it to why it’s not getting used on macOS.
