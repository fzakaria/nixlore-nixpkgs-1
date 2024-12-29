From: "Mange" <Mange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.5 -> 1.7.6
Date: Sun, 29 Dec 2024 13:31:42 +0000
Message-ID: <369121.c2564726849@nixpkgs.nixlore.dev>
In-Reply-To: <369121@nixpkgs.nixlore.dev>
References: <369121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369121#issuecomment-2564726849
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`

It's taking its sweet time and I get some build failures, probably because it relies on Nvidia graphics cards to build some CUDA drivers. I'm not sure why it wants to build VMs and the game Planetary Annihalation in order to verify this.

[EDIT:] I aborted it. Build will take a long time and fail anyway.
![bild](https://github.com/user-attachments/assets/d2da8d9a-31af-4fee-95b4-f72ed85a3a2b)
