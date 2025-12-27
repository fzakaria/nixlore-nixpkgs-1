From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF.fd: Hardcoded directory on virt-manager (can break if profile don't referrence ovmf in the configuration after nix-collect-garbage)
Date: Sat, 27 Dec 2025 18:08:58 +0000
Message-ID: <378894.c3694133635@nixpkgs.nixlore.dev>
In-Reply-To: <378894@nixpkgs.nixlore.dev>
References: <378894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378894#issuecomment-3694133635
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who ended up here after upgrading to 25.11 (or higher), it seems they removed the OVMF option and made it the default. However they changed the naming for some reason so you'll need to manually edit the XML to fix the paths (something like replacing `/run/libvirtd/nix-ovmf/OVMF-CODE.fd` with `/run/libvirtd/nix-ovmf/edk2-x86_64-secure-code.fd` or similar under the Overview tab in virt-manager (or similar))
