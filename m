From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: 7.1.1-19 -> 7.1.1-21
Date: Thu, 02 Nov 2023 10:40:26 +0000
Message-ID: <263198.c1790482682@nixpkgs.nixlore.dev>
In-Reply-To: <263198@nixpkgs.nixlore.dev>
References: <263198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263198#issuecomment-1790482682
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on armv7l-linux when building noto-fonts-emoji: https://hydra.armv7l.xyz/build/20428/nixlog/74
```
<.................................>
convert -size 136x128 canvas:none -compose copy -gravity center "png/128/emoji_u0023.png" -composite "PNG32:build/emoji/emoji_u0023.png"
convert -size 136x128 canvas:none -compose copy -gravity center "png/128/emoji_u0023_20e3.png" -composite "PNG32:build/emoji/emoji_u0023_20e3.png"
convert -size 136x128 canvas:none -compose copy -gravity center "png/128/emoji_u002a.png" -composite "PNG32:build/emoji/emoji_u002a.png"
convert: time limit exceeded `none' @ fatal/cache.c/GetImagePixelCache/1702.
convert: time limit exceeded `none' @ fatal/cache.c/GetImagePixelCache/1702.
convert: time limit exceeded `none' @ fatal/cache.c/GetImagePixelCache/1702.
make: *** [Makefile:164: build/emoji/emoji_u0023.png] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:164: build/emoji/emoji_u0023_20e3.png] Error 1
make: *** [Makefile:164: build/emoji/emoji_u002a.png] Error 1
```
