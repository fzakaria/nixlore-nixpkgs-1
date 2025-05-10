From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] poppler: 24.02.0 -> 25.05.0
Date: Sat, 10 May 2025 16:37:14 +0000
Message-ID: <405646.c2869007624@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646#issuecomment-2869007624
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fought the poppler and the poppler lost. The remaining build failures are unrelated:

- exact-audio-copy can't download a Cygwin DLL from 2011 (what)
- hqplayer-desktop source 404s (what)
- kitsas is broken by Qt 6.9 and needs a separate fix (might send a separate PR if anyone cares)
- python-efl is not compatible with Python 3.13
- tests.pkg-config is blocked by libtensorflow which is broken for weird Python reasons I did not look into
