From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Wed, 28 May 2025 08:25:15 +0000
Message-ID: <408631.c2915427135@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2915427135
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seachdamh Could you test livecd from other distro like archlinux on your server? I have just tested 2025.05.01 live cd from archlinux https://archlinux.org/download/ and saw a similar issue when I run `btrfs fi show`. I guess that it could be an issue of recent update of basic linux packages like systemd which are shared between multiple distro
