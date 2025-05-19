From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Mon, 19 May 2025 09:57:52 +0000
Message-ID: <408631.c2890404805@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2890404805
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must be hard to reproduce since I have one btrfs filesystem failed /mnt/HDDPool-data and one working /mnt/Rescue3
I switched my channel and my system back and forth between 24.11 and 25.05 yesterday and today and I have run `sudo nixos-rebuild switch --upgrade` several times. All 24.11 generations work and all 25.05 generations fail in the exact same way
