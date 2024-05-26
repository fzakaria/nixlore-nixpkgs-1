From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Sun, 26 May 2024 16:42:40 +0000
Message-ID: <311450.c2132281489@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2132281489
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue with the proprietary NVidia driver (GTX 980). The timing this issue is perfectly matching this ticket:
https://gist.github.com/Steinhagen/9d4a306acb0d041f6b51f83c1b8f409a

It seems that this issue happens if you either use SDDM with Wayland enabled, or if you start KWin using Wayland.
If you use X11, both SDDM and KWin will work as expected.
