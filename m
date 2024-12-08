From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: NixOS options to create Samba share path if do not exist
Date: Sun, 08 Dec 2024 13:56:09 +0000
Message-ID: <326121.c2525968704@nixpkgs.nixlore.dev>
In-Reply-To: <326121@nixpkgs.nixlore.dev>
References: <326121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326121#issuecomment-2525968704
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midirhee12 This is already possible for NFS, and has been for some time - perhaps a similar mechanism could be applied to Samba shares as well though:

https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=services.nfs.server.createMountPoints

https://github.com/NixOS/nixpkgs/blob/190c31a89e5eec80dd6604d7f9e5af3802a58a13/nixos/modules/services/network-filesystems/nfsd.nix#L69

https://github.com/NixOS/nixpkgs/blame/2b1ce6154862ad7f2bac1c90628fc44f9a66b209/nixos/modules/services/network-filesystems/nfsd.nix#L161
