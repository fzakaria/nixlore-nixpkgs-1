From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma freezes after entering password on NixOS 24.11
Date: Thu, 05 Dec 2024 17:46:13 +0000
Message-ID: <360678.c2521040042@nixpkgs.nixlore.dev>
In-Reply-To: <360678@nixpkgs.nixlore.dev>
References: <360678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360678#issuecomment-2521040042
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer hitting this.  I haven't updated anything - so either the issue I hit was spurious, it resolved itself, or rebuilding the font cache (which I did for a different issue) resolved it.

(In case it's the latter - I ran `fc-cache -r` because of the `nerdfonts` package split.)
