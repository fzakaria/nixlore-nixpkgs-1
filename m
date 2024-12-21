From: "deepanchal" <deepanchal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-unstable: Nerd fonts characters are blank in pkgs.nerd-fonts.jetbrains-mono
Date: Sat, 21 Dec 2024 19:03:40 +0000
Message-ID: <366979.c2558207117@nixpkgs.nixlore.dev>
In-Reply-To: <366979@nixpkgs.nixlore.dev>
References: <366979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366979#issuecomment-2558207117
X-GitHub-Login: deepanchal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that running `fc-cache -rf` fixes the issue. My broken jetbrains fonts in alacritty, waybar, & anyrun were fixed by running that cmd. Thanks!
