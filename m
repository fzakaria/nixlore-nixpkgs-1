From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virt-manager: use `dconf` to autoconnect `QEMU/KVM`
Date: Wed, 08 May 2024 17:40:33 +0000
Message-ID: <310115.c2101085018@nixpkgs.nixlore.dev>
In-Reply-To: <310115@nixpkgs.nixlore.dev>
References: <310115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310115#issuecomment-2101085018
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could probably remove the mkIf on gnome, remove the .enable on dconf and simply set the dconf settings. I think dconf is enabled by default when using gnome anyway and this also makes it work for people not using gnome but are using dconf.
