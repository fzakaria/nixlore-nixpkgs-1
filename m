From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer/cd-dvd: UEFI boot doesn't work
Date: Thu, 27 Mar 2025 21:02:33 +0000
Message-ID: <393759.c2759467513@nixpkgs.nixlore.dev>
In-Reply-To: <393759@nixpkgs.nixlore.dev>
References: <393759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393759#issuecomment-2759467513
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Access Denied" error you're getting is intriguing. I wonder if GNOME Boxes somehow managed to misconfigure your VM? Maybe you can debug the VM configuration with `virsh` or `virt-manager`, since IIUC they all work with the same libvirt backend.

Maybe Boxes is enabling some kind of secure boot for you?
