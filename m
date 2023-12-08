From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Fri, 08 Dec 2023 14:23:00 +0000
Message-ID: <272670.c1847264136@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1847264136
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thinks the issue is due to the wrapper wiping GTK_IM_MODULE and other input method related environment variables.

I think so, too. The question is do we want to figure out which environment variables we need to pass-through, and potentially do this for other features that might currently be limited, or do we just want to remove this complex wrapper and just allow Tor Browser to see all environment variables?

One other "issue" that is probably related to this is that, at least on Gnome, I see the default Gnome title bar in Tor Browser, while in Mullvad Browser it uses the more compact combined title bar that directly contains all tabs.
