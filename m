From: "Bujiraso" <Bujiraso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Wed, 31 Jan 2024 21:22:05 +0000
Message-ID: <273549.c1919991359@nixpkgs.nixlore.dev>
In-Reply-To: <273549@nixpkgs.nixlore.dev>
References: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549#issuecomment-1919991359
X-GitHub-Login: Bujiraso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still occurring today.
Using another getty (CTRL+ALT+F2) to kill the `session-c1.scope` via systemd _seems_ to let me log-in, but things are unstable.
The screen keeps locking up entirely, the mouse cursor goes back to the X11 default black :x: and odd things are happening.

I cannot @ any maintainers with my current role settings, so could someone please do so? Thanks
I would appreciate debugging help on this.
I have another laptop of the same model where 23.11 works and the diff is absurd between what's working and what's not. I can't spot the problem. This is the full delta:

`[clipped -- I got to the point where the only delta was UUID's on the filesystems. Nothing else]`
