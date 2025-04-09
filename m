From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Segmentation fault
Date: Wed, 09 Apr 2025 21:22:19 +0000
Message-ID: <392387.c2791026301@nixpkgs.nixlore.dev>
In-Reply-To: <392387@nixpkgs.nixlore.dev>
References: <392387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392387#issuecomment-2791026301
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `__GLX_VENDOR_LIBRARY_NAME="" kicad` worked for me (also nvidia drivers)

Thanks for further narrowing it down!

I guess you only have this issue if you have it set like I did. But I think you can also remove it without any issues
