From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide/nixos: remove `with lib;` part 12
Date: Tue, 31 Dec 2024 18:18:11 +0000
Message-ID: <369419.c2566640104@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419#issuecomment-2566640104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, breaking things.
```
       error: undefined variable 'optional'
       at /nix/store/1jvzqyay4rb8bqyv0jbdwk9wb0frrhfs-source/nixos/modules/services/x11/desktop-managers/xfce.nix:130:10:
          129|     ] # TODO: NetworkManager doesn't belong here
          130|       ++ optional config.networking.networkmanager.enable networkmanagerapplet
             |          ^
```
