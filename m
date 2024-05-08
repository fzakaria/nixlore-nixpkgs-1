From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virt-manager: use `dconf` to autoconnect `QEMU/KVM`
Date: Wed, 08 May 2024 18:01:21 +0000
Message-ID: <310115.c2101118670@nixpkgs.nixlore.dev>
In-Reply-To: <310115@nixpkgs.nixlore.dev>
References: <310115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310115#issuecomment-2101118670
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could probably remove the mkIf on gnome, remove the .enable on dconf and simply set the dconf settings. I think dconf is enabled by default when using gnome anyway and this also makes it work for people not using gnome but are using dconf.

Done! I didn't realize that DEs other than `GNOME` also use `dconf`. Now, the default behavior of this module is to add the `dconf` setting for `virt-manager`, and leave the actual enabling of `programs.dconf` itself to the desktop environments' modules.
