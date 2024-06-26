From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Wed, 26 Jun 2024 19:52:27 +0000
Message-ID: <302059.c2192514619@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2192514619
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me it happes only on Wayland, either Gnome or KDE Plasma 6. This doesn't happen in the stable branch.

~~It's hit the stable branch - interestingly, this wasn't present on 24.05 branch-off :)~~ Ahem, apparently I'd forgotten I've been using `linux_xanmod_latest`, so there was probably a recent-ish change there. I think it only happens on wayland because by default an X11 setup probably doesn't try to render with the second card.

Blacklisting simpledrm with the `kernelParams` is a no-go - it makes disk encryption prompts disappear, which will net us a lot of confusion at best.
