From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Failed to find executable TERMINFO
Date: Sun, 29 Jun 2025 17:59:51 +0000
Message-ID: <420903.c3016925371@nixpkgs.nixlore.dev>
In-Reply-To: <420903@nixpkgs.nixlore.dev>
References: <420903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420903#issuecomment-3016925371
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Image](https://github.com/user-attachments/assets/c1c218c3-f9dd-45e6-944e-0edfec81a2f0)

Unlikely. xfce4 terminal, alacritty, foot, xterm all work perfectly fine.

There is also little reason why a terminal emulator should have any impact on the commands being run. If it were the shell, okay sure, but its the terminal emulator. If the terminal emulator can't run certain commands, something is very wrong.
