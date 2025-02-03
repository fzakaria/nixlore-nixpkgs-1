From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb: segmentation faults in stable (24.11) and unstable, and issues in service module
Date: Mon, 03 Feb 2025 13:01:52 +0000
Message-ID: <378888.c2630946583@nixpkgs.nixlore.dev>
In-Reply-To: <378888@nixpkgs.nixlore.dev>
References: <378888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378888#issuecomment-2630946583
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just linked my code for information, but I just made those quick changes for myself, not for a PR yet.

I think it would be nice to get some feedback from the maintainers first.
Maybe they are already working on something or have a better idea on how to handle things.

I'm not in a rush because my config works and my cluster runs fine on NixOS without needing to upstream the changes ASAP.

If you didn't know, you can replace a NixOS module with your own version using `disabledModules`. Here's how I do it: https://github.com/PaulGrandperrin/nix-systems/blob/main/nixosModules/nixos-oci/configuration.nix#L2
