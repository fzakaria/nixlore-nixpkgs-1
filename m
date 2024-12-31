From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio: 30.2.3 -> 31.0.1
Date: Tue, 31 Dec 2024 03:08:53 +0000
Message-ID: <369193.c2566095059@nixpkgs.nixlore.dev>
In-Reply-To: <369193@nixpkgs.nixlore.dev>
References: <369193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369193#issuecomment-2566095059
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On /nix/store/4vv6m7p0smvj17galaa3pibd6l3ix583-obs-studio-31.0.0 (from `/nix/store/dkzk1ivb38s1ycq5yab7914h68arm4cy-obs-studio-31.0.0.drv`), I get WHIP support, and the browser source doesn't seem to make OBS hang for me.

That said... it does seem to start making OBS consume 100% CPU if I add a browser source, even if I then remove it. It doesn't happen with 30.2.3, though, even with the new build system.

I bumped libcef to 127.0.6533.120 (since OBS 31.0 apparently is using 127.0.6533), but it still does it. It might be https://github.com/obsproject/obs-studio/issues/11485, or thereabouts.
