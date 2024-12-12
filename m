From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Can't set dhcp hostname
Date: Thu, 12 Dec 2024 14:32:11 +0000
Message-ID: <364198.c2539120707@nixpkgs.nixlore.dev>
In-Reply-To: <364198@nixpkgs.nixlore.dev>
References: <364198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364198#issuecomment-2539120707
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant technically correct - the option is documented. Its default points to `config.system.nixos.distroId` which is missing. And neither it says `nixos` anywhere.
