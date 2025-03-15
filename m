From: "colgrave34" <colgrave34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing default terminal in KDE does not work with console app file associations in Dolphin
Date: Sat, 15 Mar 2025 02:02:46 +0000
Message-ID: <349721.c2726118679@nixpkgs.nixlore.dev>
In-Reply-To: <349721@nixpkgs.nixlore.dev>
References: <349721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349721#issuecomment-2726118679
X-GitHub-Login: colgrave34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm runing KDE 6.2.5 and I'm not using `home-manager` and didn't manually run `sudo xdg-mime default kitty.desktop application/x-desktop`. 
But I fixed it but adding the following to the `~/.config/kdeglobals` in the `[General]` section:
```
TerminalApplication=alacritty
TerminalService=Alacritty.desktop
```
Source: https://wiki.archlinux.org/title/Dolphin#Change_the_default_terminal_emulator
I just want to leave it here for reference’s sake.
