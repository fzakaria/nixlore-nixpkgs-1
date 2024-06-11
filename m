From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Tue, 11 Jun 2024 18:43:15 +0000
Message-ID: <303074.c2161394377@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2161394377
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i meant simply enabling vpl, i just want to be able to get this, without rebuilding jellyfin every time, lol
```sh
nix shell --impure --expr 'with (import <nixpkgs> {}); jellyfin.override { ffmpeg = jellyfin-ffmpeg.override { ffmpeg_6-full = ffmpeg_6-full.override { withMfx = false; withVpl = true; };};}'
```
