From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qttools
Date: Sat, 22 Feb 2025 10:34:18 +0000
Message-ID: <383932.c2676139063@nixpkgs.nixlore.dev>
In-Reply-To: <383932@nixpkgs.nixlore.dev>
References: <383932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383932#issuecomment-2676139063
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! What revision of nixpkgs are you testing with?

I just built qttools again, and again got 643bd271bde7081e0dcb64e06a77245210949c3c as the build id for libQt6Designer.so.6.8.2 . That suggests perhaps it's not a timing things, but there is a difference between my system and your system (and hydra) that is leaking through. Not sure what that would be, though... I'm on `Linux rigter 6.12.11 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jan 23 16:23:05 UTC 2025 x86_64 GNU/Linux` - any notable difference there?
