From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Tue, 14 Jul 2026 16:50:09 +0000
Message-ID: <379807.c4971746064@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-4971746064
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not immediately able to reproduce this on Hyprland. There is a PR that's meant to fix some issues with hardware decoding. I would recommend trying https://github.com/NixOS/nixpkgs/pull/528535 to see if this helps.

```bash
export NIXPKGS_ALLOW_UNFREE=1
nix run github:samhatter/nixpkgs/plex-desktop-disabling-bundled-gmmlib#plex-desktop --impure
```
