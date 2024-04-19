From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dbus-python: 1.2.18 -> 1.3.2
Date: Fri, 19 Apr 2024 00:12:22 +0000
Message-ID: <272150.c2065517735@nixpkgs.nixlore.dev>
In-Reply-To: <272150@nixpkgs.nixlore.dev>
References: <272150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272150#issuecomment-2065517735
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix, @SuperSandro2000 !

I actually spent a weekend back then trying to make this work but failed. I thought I could make the meson do the correct lib placement "natively" and got stuck trying. 
Turns out it can't be done after all and a quick `mv` would've solved my issues. Oh well :smiley:
