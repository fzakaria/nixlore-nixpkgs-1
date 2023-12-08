From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fcitx5` unable to work in `tor-browser` in `xfce`
Date: Fri, 08 Dec 2023 14:47:48 +0000
Message-ID: <272670.c1847310384@nixpkgs.nixlore.dev>
In-Reply-To: <272670@nixpkgs.nixlore.dev>
References: <272670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272670#issuecomment-1847310384
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `GTK_IM_MODULE` and `XMODIFIERS` alone should be enough to fix this issue.

I'll create a PR later today (unless someone else is quicker) to add these variables to `tor-browser`'s wrapper.
