From: "fpf3" <fpf3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 26 Jun 2025 16:54:39 +0000
Message-ID: <418473.c3009129336@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3009129336
X-GitHub-Login: fpf3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream doesn't seem to really care about/support the 11.x branch anymore

After reproducing it with 11.28.0, I also made a custom derivation to build 12.0.5, and was able to reproduce it there as well.

The fact that not every floorp user is complaining is suspicious. I use an X11 wm, maybe I will try to reproduce with Wayland later today.
