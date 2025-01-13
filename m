From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF `passthru.firmware`: MMIO emulation failed
Date: Mon, 13 Jan 2025 13:56:42 +0000
Message-ID: <373416.c2587173622@nixpkgs.nixlore.dev>
In-Reply-To: <373416@nixpkgs.nixlore.dev>
References: <373416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373416#issuecomment-2587173622
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just setting up Xen the first time so I actually have no experience with xen...
But after all the guest I'm testing is just pointing to a nixos installation iso, I haven't done anything to the guest yet
Well at least if I remove bios='ovmf' the guest runs in BIOS mode normally...
