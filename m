From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.randomEncryption keySize and sectorSize options appropriate value types are null or signed integer but the example shows string(remove quatation marks)
Date: Wed, 11 Jun 2025 07:30:40 +0000
Message-ID: <416084.c2965710202@nixpkgs.nixlore.dev>
In-Reply-To: <416084@nixpkgs.nixlore.dev>
References: <416084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416084#issuecomment-2965710202
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm: https://search.nixos.org/options?channel=25.05&show=swapDevices.*.randomEncryption.sectorSize&from=0&size=50&sort=relevance&type=packages&query=sectorSize

I think this should be fixed in nixpkgs at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/swap.nix#L47-L73 (similar to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/swap.nix#L117-L126)

Shall I transfer this issue to that repo?
