From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use vim instead of nano
Date: Fri, 15 Mar 2024 07:30:26 +0000
Message-ID: <296088.c1999084481@nixpkgs.nixlore.dev>
In-Reply-To: <296088@nixpkgs.nixlore.dev>
References: <296088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296088#issuecomment-1999084481
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this move necessary, exactly? Don't get me wrong, I'm a Neovim user myself — but (n)vim isn't exactly the easiest thing to understand how to use for new users. Nano isn't *perfect*, but it is more intuitive for the uninitiated than modal controls, `:wq` and hjkl.

Besides, plenty of distros ship *both* vim and nano by default — I don't quite understand why we couldn't just do that
