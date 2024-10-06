From: "Abaan404" <Abaan404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite segfault on startup
Date: Sun, 06 Oct 2024 18:56:46 +0000
Message-ID: <346368.c2395544056@nixpkgs.nixlore.dev>
In-Reply-To: <346368@nixpkgs.nixlore.dev>
References: <346368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346368#issuecomment-2395544056
X-GitHub-Login: Abaan404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thank you so much for your help, turns out it was my nvidia drivers (maybe wayland?) not being detected by my compositor (hyprland). Infact anything x11 would segfault and I just never realized it since everything I use is on wayland these days (quartus was the first x11 app I ran but since it doesnt print an error I just never found out what went wrong).

If anyone else comes across this I simply moved my hyprland config from home-manager to `configuration.nix`.

Once again thanks alot and sorry for any inconvinience.
