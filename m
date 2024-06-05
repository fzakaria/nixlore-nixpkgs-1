From: "lig3" <lig3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session hangs when logging in too fast after boot
Date: Wed, 05 Jun 2024 09:47:53 +0000
Message-ID: <312772.c2149365270@nixpkgs.nixlore.dev>
In-Reply-To: <312772@nixpkgs.nixlore.dev>
References: <312772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312772#issuecomment-2149365270
X-GitHub-Login: lig3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if my case relates. Anyway mine is that, after logging in, wallpaper shows up correctly, but everything else hangs with no reaction. 

This happens quite often, but not always. 

My current workaround is to restart the display manager in another tty (`Ctrl + Alt + F2` then execute `sudo systemctl restart display-manager.service`) per [this](https://www.reddit.com/r/NixOS/comments/15xd5r5/how_to_restart_gnome_in_a_different_tty/).
