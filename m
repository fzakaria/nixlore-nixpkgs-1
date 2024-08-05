From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 14:26:41 +0000
Message-ID: <332495.c2269212279@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269212279
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, weird. The patches I added are specifically meant to address this. Maybe there’s some macOS‐only FFmpeg code path somehow?

I thought Qt WebEngine was just broken on Darwin so I didn’t think to test the build there, sorry; apparently it’s only Qt 6 that has that problem. I’ll try to look into this soon.
