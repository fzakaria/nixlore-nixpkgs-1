From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Fri, 08 Dec 2023 14:26:21 +0000
Message-ID: <272670.c1847273868@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1847273868
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which environment variables we need to pass-through

`GTK_IM_MODULE` and `XMODIFIERS` alone should be enough to fix this issue.

> I see the default Gnome title bar in Tor Browser,

I think these cosmetic issues can actually be seen as a feature since it could, in theory, reduce some fingerprints? But it's up to upstream to fix these loose ends, no reason to ask users to sanitize their environment.
