From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `smplayer` and `vlc` do not run under GNOME Wayland
Date: Wed, 22 May 2024 15:20:44 +0000
Message-ID: <313695.c2125071038@nixpkgs.nixlore.dev>
In-Reply-To: <313695@nixpkgs.nixlore.dev>
References: <313695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313695#issuecomment-2125071038
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried. I have problems with other programs as well, like Steam.

I think they are running with Xwayland. I have tried this:
```
$ xlsclients
ce1  gsd-xsettings
ce1  vlc
ce1  steamwebhelper
ce1  steam
```

So there must be something wrong with my Xwayland configuration, so that I can't see the windows at all...
