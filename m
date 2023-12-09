From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: fix support for input methods
Date: Sat, 09 Dec 2023 12:44:49 +0000
Message-ID: <272972.c1848399844@nixpkgs.nixlore.dev>
In-Reply-To: <272972@nixpkgs.nixlore.dev>
References: <272972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272972#issuecomment-1848399844
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that "ONLY" `NIX_PROFILES` is required for `fcitx5` to work properly on my machine. `GTK_IM_MODULE` and `XMODIFIERS` are not required.

Interesting. When I add `NIX_PROFILES` in addition to the other variables, my ibus setup still doesn't work, though.
