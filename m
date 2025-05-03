From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sat, 03 May 2025 16:20:33 +0000
Message-ID: <400661.c2848695136@nixpkgs.nixlore.dev>
In-Reply-To: <400661@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#issuecomment-2848695136
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! Made a quick change since I just realized `plex-desktop` and `plex-htpc` use the same `~/.local/share` path but that may not fix the issue you're seeing. Does `plex-desktop` have the same launching issue?

EDIT: I've cleared out my `~/.local/share/plex` folder to make sure things work with a fresh instance and there doesn't seem to be anything wrong. Does it log anything to `~/.local/share/plex/Logs/Plex HTPC.log`?
