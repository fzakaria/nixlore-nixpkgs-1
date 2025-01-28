From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng shouldn't strip kernel modules
Date: Tue, 28 Jan 2025 22:45:04 +0000
Message-ID: <368249.c2620207943@nixpkgs.nixlore.dev>
In-Reply-To: <368249@nixpkgs.nixlore.dev>
References: <368249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368249#issuecomment-2620207943
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue...
`boot.initrd.systemd.strip = false;`
fixed it for me

 @ElvishJerricco if you want a removal of `boot.initrd.systemd.strip` i can PR it
