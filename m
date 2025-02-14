From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF.fd: Hardcoded directory on virt-manager (can break if profile don't referrence ovmf in the configuration after nix-collect-garbage)
Date: Fri, 14 Feb 2025 18:17:29 +0000
Message-ID: <378894.c2659984802@nixpkgs.nixlore.dev>
In-Reply-To: <378894@nixpkgs.nixlore.dev>
References: <378894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378894#issuecomment-2659984802
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The `virtualisation.libvirtd.qemu.ovmf` options are not respected.

That's why OVMF needs fixes too
