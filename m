From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Fri, 17 Jan 2025 07:53:54 +0000
Message-ID: <373539.c2597634592@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2597634592
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a discovery; jellyfin-media-player runs under xwayland on my NixOS GNOME system!
```
$ xlsclients
bf-laptop  keepassxc
bf-laptop  gsd-xsettings
bf-laptop  jellyfinmediaplayer         <----- It's a xwayland client, not native wayland
bf-laptop  mutter-x11-frames
```
So that should explain some things... but why isn't it using native wayland?
