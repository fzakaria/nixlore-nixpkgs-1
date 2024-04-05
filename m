From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add systemd-resolved when `boot.initrd.systemd.network` is enabled
Date: Fri, 05 Apr 2024 08:09:44 +0000
Message-ID: <301142.r1982307455@nixpkgs.nixlore.dev>
In-Reply-To: <301142@nixpkgs.nixlore.dev>
References: <301142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301142#pullrequestreview-1982307455
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this should all go in `nixos/modules/system/boot/resolved.nix` rather than `networkd.nix`
