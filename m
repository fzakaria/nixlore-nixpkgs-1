From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Compress squashfs with zstd 19
Date: Tue, 10 Sep 2024 06:41:33 +0000
Message-ID: <338652.c2339797741@nixpkgs.nixlore.dev>
In-Reply-To: <338652@nixpkgs.nixlore.dev>
References: <338652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338652#issuecomment-2339797741
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ElvishJerricco for your investigation. Could the same argument be made for the netboot variant?

https://github.com/NixOS/nixpkgs/blob/28108159e3ac34437a49c74f59eb225549f08b4c/nixos/modules/installer/netboot/netboot.nix#L11-L17

That variant is also used, when doing a kexec.
