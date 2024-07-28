From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {qt5,qt6}.qtwebengine: add patches for FFmpeg 7
Date: Sun, 28 Jul 2024 21:08:52 +0000
Message-ID: <330648.c2254648675@nixpkgs.nixlore.dev>
In-Reply-To: <330648@nixpkgs.nixlore.dev>
References: <330648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330648#issuecomment-2254648675
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Arch patches are just compilations of upstream Chromium changes.

The Qt 6 WebEngine build got OOM‐killed on the community builder so the `nixpkgs-review` is still chugging away, but I verified that it all builds previously FWIW, so unless something unexpected changes there should be no regressions.
