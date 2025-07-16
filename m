From: "Australopio" <Australopio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reuse Nixos Installation USB, nixos is permanently stored in my USB
Date: Wed, 16 Jul 2025 03:50:47 +0000
Message-ID: <425231.c3076635020@nixpkgs.nixlore.dev>
In-Reply-To: <425231@nixpkgs.nixlore.dev>
References: <425231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425231#issuecomment-3076635020
X-GitHub-Login: Australopio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please provide `lsblk` also before the `dd` command? Because dd will happily create an ordinary file in /dev/ if asked to write to a non-existent device.
> 
> (Also, is the USB drive unmounted before dd?)

Bro I'm feeling almost stupid for such a fuss, but I don't know why this scheme always creates a cached or "Lost+Found" file, being the rest unusable, but I read someone said "Disks(Gnome)" is very powerful, so I went and used it with an option that reads take ownership, I did it and voilá, format again and the USB is good to go. Sorry for causing you inconveniences, but I will use another Linux, without so much trouble at least for me with packages, but cheers, almost every comment I've read speaks wonders about it, so this little guy salutes and congratulates you all, thank you very much.
