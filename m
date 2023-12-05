From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 19:43:09 +0000
Message-ID: <271866.c1841505180@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1841505180
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jup. Upstream broke the compatibility of the keyboard layout. :(

https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/merge_requests/508

The fix was to replace 
`EIGHT_LEVEL_LEVEL_FIVE_LOCK` with 
`EIGHT_LEVEL_WITH_LEVEL5_LOCK`

and 
`EIGHT_LEVEL_ALPHABETIC_LEVEL_FIVE_LOCK` with
`EIGHT_LEVEL_ALPHABETIC_WITH_LEVEL5_LOCK`


And then restart linux. (just restarting the desktop did not work for me)

~I will open a different issue for the wrong "de" (german) keymap in the tty.~ apparently this is how the "de" keymap always worked, and I never noticed. https://bbs.archlinux.org/viewtopic.php?id=99592 

Also for the warning not being shown. Maybe someone might want to create a new issue or PR for that.
