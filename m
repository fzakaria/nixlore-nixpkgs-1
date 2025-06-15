From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Sun, 15 Jun 2025 10:02:36 +0000
Message-ID: <413165.c2973630812@nixpkgs.nixlore.dev>
In-Reply-To: <413165@nixpkgs.nixlore.dev>
References: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165#issuecomment-2973630812
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm still seeing `Waiting 10 seconds for LUKS to request a passphrase......` and the process never exits. Not sure if related but both the targets I'm testing against are running stable.
EDIT: i should also mention that the hosts are running tailscale, I'll try to do an unlock using their external IP as well.
