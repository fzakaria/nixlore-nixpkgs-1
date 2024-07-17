From: "domodoiddd" <domodoiddd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Second monitor doesn't work
Date: Wed, 17 Jul 2024 12:22:09 +0000
Message-ID: <303153.c2233191991@nixpkgs.nixlore.dev>
In-Reply-To: <303153@nixpkgs.nixlore.dev>
References: <303153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303153#issuecomment-2233191991
X-GitHub-Login: domodoiddd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding https://gist.github.com/domodoiddd/0b922eef22e86304c865b43c929a848a#file-hyprland-conf-L24-L25, can you comment those lines out and see what Hyprland does on its own? I know there have been cases where `monitor=` lines would cause issues.

I disabled those lines, rebooted, connected second monitor, nothing happens(I mean as always the monitor seems to turn on, but there is no image, the monitor turns off after a one/two second/seconds).
I tried to use wdisplays in two situations:
1) run wdisplays before connecting the second monitor, I get this error: Gdk-Message: $Time: Error flushing display: Broken pipe
Also in the same situation I can get this error: Error 71 (Protocol error) dispatching to Wayland display.
2) run wdisplays when the second monitor is already connected, I get this error: Error flushing display: Protocol error
