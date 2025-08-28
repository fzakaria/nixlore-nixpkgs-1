From: "kosuke-suzuki" <kosuke-suzuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Thu, 28 Aug 2025 15:08:55 +0000
Message-ID: <288641.c3233894593@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-3233894593
X-GitHub-Login: kosuke-suzuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello.
I also have the same issue and the workaround `WEBKIT_DISABLE_COMPOSITING_MODE=1` works fine for me, too.
Actually I installed GnuCash as a flatpak package so it is not appropriate to write here, but since the workaround provided here works well let me show you some appreciations.
Thank you!
