From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Tue, 14 Jan 2025 10:50:08 +0000
Message-ID: <373539.c2589593499@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2589593499
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor can you confirm that my findings are correct?

Not enough time/skill on my part.

> Did you test this change on a wayland system?

Yes. I run NixOS with GNOME (navigating to "Settings -> About -> System Details" shows "Wayland") and verified this PR there. I'm pretty sure the Jellyfin icon worked fine before, and it wasn't until the [upstream change](https://github.com/jellyfin/jellyfin-media-player/commit/7f72a3e9ff9df7d02d27d02496355944289d9bfe) that it broke for me ([and a few others](https://github.com/jellyfin/jellyfin-media-player/issues/649)).
