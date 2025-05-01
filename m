From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Thu, 01 May 2025 19:28:51 +0000
Message-ID: <396793.c2845578597@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2845578597
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unifont is a separate issue

Probably, but I should note that enabling `useEmbeddedBitmaps` fixed my issue with unifont too and I think it too broke at the same time as Noto color emoji (but I don't know when, it is very confusing indeed).

> It sounds like the Google Font version is at least a little more compatible, what do people think about just packaging that "binary" version instead?

I don't think there's an "official" way to download (get the actual URLs for) TTFs from Google Fonts without going through the website and ending up with this mess: https://fonts.gstatic.com/s/notocoloremoji/v34/Yq6P-KqIXTD0t4D9z1ESnKM3-HpFab5s79iz64w.ttf

Which might even invalidate after some time.
