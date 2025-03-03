From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: fix hardware acceleration, 1.101.0 -> 1.108.1
Date: Mon, 03 Mar 2025 22:24:05 +0000
Message-ID: <381335.c2695703962@nixpkgs.nixlore.dev>
In-Reply-To: <381335@nixpkgs.nixlore.dev>
References: <381335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381335#issuecomment-2695703962
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also worth noting that this addresses https://github.com/NixOS/nixpkgs/issues/328923. This PR cleans up the use of `LIBGL_DRIVERS_PATH` in the process.
