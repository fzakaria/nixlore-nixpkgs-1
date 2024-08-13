From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: 3.3.8, calamares-nixos-extensions: 0.3.18
Date: Tue, 13 Aug 2024 21:57:27 +0000
Message-ID: <331607.c2287207708@nixpkgs.nixlore.dev>
In-Reply-To: <331607@nixpkgs.nixlore.dev>
References: <331607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331607#issuecomment-2287207708
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/322342

https://www.reddit.com/r/NixOS/s/7dPUFMZgVv

The upper issue is closed with your PR.

I have three completely different hosts (amd laptop, intel+nvidia desktop, intel laptop), all three machines can't install nixos with swap from graphical installer. It's with 24.05. When - 23.11 was released swap could been created at least on two of my machines. 

Interesting, after encountering the issue I tried to install 23.11 iso that I found [here](https://releases.nixos.org/nixos/23.11/nixos-23.11.7870.205fd4226592), and swapon from graphical installer also crushed.

Installation from terminal works as intended.
