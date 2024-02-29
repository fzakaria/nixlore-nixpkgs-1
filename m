From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 13:49:59 +0000
Message-ID: <286522.c1971187274@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1971187274
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just switched to plasma6 - first impression is that i had no wallpaper or taskbars but were able to start apps using super key. Everything appeared after changing resolution to some bogus one and reverting to original one and it seems to be working so far.

I have only an issue with kscreenlocker_greet that I can unlock the screen only if I type correct password. If I make an mistake, I am unable to unlock and have to switch to text tty, kill the kscreenlocker and do loginctl unlock-session. But that is not new in my setup - had the same issue on plasma5 (both wayland and x11) and have no idea how to approach this :/
