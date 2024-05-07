From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper is not in the user's timezone
Date: Tue, 07 May 2024 01:24:35 +0000
Message-ID: <309683.c2097192767@nixpkgs.nixlore.dev>
In-Reply-To: <309683@nixpkgs.nixlore.dev>
References: <309683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309683#issuecomment-2097192767
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! I actually don't use homemanager myself but I am on NixOS. I just realized your post mentioned you are on Ubuntu so yeah disregard the `time.timeZone` comment.

Setting `TZ` in your shell works but probably won't persist. Looks like this guide has some instructions on setting your timezone with `timedatectl`

https://linuxize.com/post/how-to-set-or-change-timezone-on-ubuntu-20-04/

I tried looking for the home-manager method of doing that but I don't see any options for it. Maybe someone more familiar with home-manager will chime in.
