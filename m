From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {qt5,qt6}.qtwebengine: add patches for FFmpeg 7
Date: Mon, 29 Jul 2024 00:56:51 +0000
Message-ID: <330648.c2254750308@nixpkgs.nixlore.dev>
In-Reply-To: <330648@nixpkgs.nixlore.dev>
References: <330648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330648#issuecomment-2254750308
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that `qt6.qtmultimedia` is pinned to `ffmpeg_6`. So there could potentially be issues with stuff that links both of those. I think there’s no obstacle to bumping that dependency, though; Arch ships it with FFmpeg 7. (The `nixpkgs-review` is, of course, still going.)
