From: "juipeltje" <juipeltje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Soteria systemd service does not start
Date: Tue, 25 Mar 2025 16:21:56 +0000
Message-ID: <373290.c2751825161@nixpkgs.nixlore.dev>
In-Reply-To: <373290@nixpkgs.nixlore.dev>
References: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290#issuecomment-2751825161
X-GitHub-Login: juipeltje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just ran into the same issue. another solution that worked for me is if you happen to be using the command `dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP` in your config like i do, just add `XDG_SESSION_ID` to the end of that command. (btw thanks @cccslater for figuring out which environment variable it was :) )
