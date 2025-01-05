From: "otisdog8" <otisdog8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Sun, 05 Jan 2025 05:39:42 +0000
Message-ID: <303074.c2571509943@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2571509943
X-GitHub-Login: otisdog8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I had to apply the workaround from https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2048868966 because otherwise jellyfin would silently fallback to software encoding for av1 (on an Arc A380). Once I enabled vpl it worked flawlessly.
