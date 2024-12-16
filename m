From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Mon, 16 Dec 2024 22:30:47 +0000
Message-ID: <323956.c2546992653@nixpkgs.nixlore.dev>
In-Reply-To: <323956@nixpkgs.nixlore.dev>
References: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2546992653
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely worth mentioning the systemd-networkd and systemd.link/systemd-udevd associations for the `networking.interfaces.<name>.wakeOnLan.enable` option so it appears in the description of the option search web interface at search.nixos.org.  I know that is at least being extracted from nixpkgs directly which means that knowledge will be directly in the repository at that point.

Probably worth mentioning in the user manual also.  But I have no idea at the moment how that is being maintained in relation to the nixpkgs repo itself.
