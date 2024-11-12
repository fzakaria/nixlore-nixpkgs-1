From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Tue, 12 Nov 2024 03:10:00 +0000
Message-ID: <347651.c2469502800@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2469502800
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> launching Desktop Entry

So, desktop entry by path supported now? Last time we had this conversation, we didn't. 

> Our current uwsm module implementation isn't great in this regard and we should fix that

There's definitely a room for improvement. Pretty much did a barebones implementation based on what was available at that time

> Question for @fufexan and @JohnRTitor do we want to support non-uwsm launch in our hyprland and hypridle modules?

I was thinking of an one click toggle `programs.hyprland.withUWSM` (disabled by default, for now) to atleast configure the Hyprland with UWSM session. This would replace the original Hyprland.desktop file. Of course, Hyprland could still be launched standalone via a TTY.
