From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts broken in gnome after the split
Date: Tue, 03 Dec 2024 01:40:42 +0000
Message-ID: <361264.c2513352592@nixpkgs.nixlore.dev>
In-Reply-To: <361264@nixpkgs.nixlore.dev>
References: <361264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361264#issuecomment-2513352592
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running `fc-cache -r`, this solved the problem for me.

Seems that GNOME font viewer have bad error messages, when I try to run kitty, it gave me the error that it is not finding a path pointing to the path. Then I checked fc-cache and tried to rebuild it.
