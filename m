From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk: does not set DISPLAY= properly on X11, fails to start
Date: Thu, 22 May 2025 11:51:41 +0000
Message-ID: <396840.c2900936643@nixpkgs.nixlore.dev>
In-Reply-To: <396840@nixpkgs.nixlore.dev>
References: <396840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396840#issuecomment-2900936643
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the window manager's job to initialise and set proper enviornment variables like DISPLAY and WAYLAND_DISPLAY. It also should import those variables properly into Systemd and Dbus environment.

See https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2898279541 for few examples on how to handle this.
