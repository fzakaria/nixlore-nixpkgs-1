From: "domodoiddd" <domodoiddd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Second monitor doesn't work
Date: Thu, 11 Jul 2024 10:01:57 +0000
Message-ID: <303153.c2222527880@nixpkgs.nixlore.dev>
In-Reply-To: <303153@nixpkgs.nixlore.dev>
References: <303153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303153#issuecomment-2222527880
X-GitHub-Login: domodoiddd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please confirm if you see this on the latest release (0.41.2 as of now)!

On the latest release I get the same result, second monitor doesn't work, wdisplays command/program crashes with error when I connect second monitor, the error is "Gdk-Message: 12:54:13.431: Error 71 (Protocol error) dispatching to Wayland display."

By the way, I used second monitor somehow on hyprland on the previous version, on startup I just connect second monitor to the laptop(so linux/system was turned off) and then after boot... Somehow hyprland worked with second monitor, but there were issues too, but at least it worked, I will try the same with this version later
