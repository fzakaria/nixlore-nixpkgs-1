From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 28 Feb 2025 03:29:20 +0000
Message-ID: <329496.c2689633728@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2689633728
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, #384243 was also merged, which updates lemurs to 0.4.0. 

I've been doing some testing on my own module which uses the latest version and I've been running into the same sort of issues, TTY login works fine but I can't seem to get a graphical session working correctly. Not sure what's up, mine has something to do with dbus saying it can't initialize an X11 session, even though I'm trying to start a wayland one. Haven't tested for X11 yet. 

I think I might give some testing on this module a shot as well, see if I can figure out anything.
