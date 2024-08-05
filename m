From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 14:29:30 +0000
Message-ID: <332495.c2269218314@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269218314
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, `ch_layout` is the *new* API. I’m confused. All I can think is either:

1. `ffmpeg_7` isn’t FFmpeg 7 for you (and Hydra?) somehow, or
2. we’re not actually using that FFmpeg 7 (using the vendored one instead but only on Drawin maybe?).
