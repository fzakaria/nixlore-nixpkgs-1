From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio: 30.2.3 -> 31.0.1
Date: Thu, 02 Jan 2025 00:41:12 +0000
Message-ID: <369193.c2567201736@nixpkgs.nixlore.dev>
In-Reply-To: <369193@nixpkgs.nixlore.dev>
References: <369193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369193#issuecomment-2567201736
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, dropping https://github.com/obsproject/obs-browser/commit/98d94a432264c1754e4dea1501a5ce36b04b1718 avoids the CPU spike but then reintroduces the problem with keyboard inputs causing OBS to crash in custom browser docks (which... are only enabled under X11, which confused me for a bit while trying to work out why the menu options don't show up on Wayland).
