From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Thu, 15 May 2025 08:29:54 +0000
Message-ID: <392673.c2883009635@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2883009635
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie thanks for the confirmation that it's not me being stupid 😂 

Yes, same output here. I think it might be a dependency of [nixos disko](https://github.com/nix-community/disko). 

And absolutely no clue how to fix that. But I'll open a fresh issue about this later on.
