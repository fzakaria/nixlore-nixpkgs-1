From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntpd: permission denied error
Date: Thu, 19 Dec 2024 13:23:02 +0000
Message-ID: <366475.c2553948453@nixpkgs.nixlore.dev>
In-Reply-To: <366475@nixpkgs.nixlore.dev>
References: <366475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366475#issuecomment-2553948453
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have an impermanence setup but can't seem to replicate this. I set the system time to an incorrect time, and it readjusted as expected after a while without error. The only thing I have in my setup (which you might not) is that I've got `/var/lib` on it's own btrfs subvolume, so it isn't deleted on boot.
