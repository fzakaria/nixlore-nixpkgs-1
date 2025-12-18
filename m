From: "juipeltje" <juipeltje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soteria systemd service does not start
Date: Thu, 18 Dec 2025 21:09:14 +0000
Message-ID: <373290.c3672227775@nixpkgs.nixlore.dev>
In-Reply-To: <373290@nixpkgs.nixlore.dev>
References: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290#issuecomment-3672227775
X-GitHub-Login: juipeltje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > just ran into the same issue. another solution that worked for me is if you happen to be using the command `dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP` in your config like i do, just add `XDG_SESSION_ID` to the end of that command. (btw thanks [@cccslater](https://github.com/cccslater) for figuring out which environment variable it was :) )
> 
> Do you add this in your window manager config?

yes. It depends on which window manager you use, but in Sway for example you just put it as an exec line in your config, similar to how you autostart other programs.
