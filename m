From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord with Vencord not working/ app is damaged
Date: Sat, 16 Nov 2024 20:16:36 +0000
Message-ID: <355950.c2480779970@nixpkgs.nixlore.dev>
In-Reply-To: <355950@nixpkgs.nixlore.dev>
References: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950#issuecomment-2480779970
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure how I can help you further, both nixpkgs and nixcord work fine, but I notice this:

https://github.com/ojsef39/nix-personal/blob/cc403ba411a148b8a7dad8f4632258f1262d60e0/hosts/darwin/system.nix#L33

Are those dotfiles, the ones you're using right now? If yes then you're using a completely different derivation *(in this case vanilla discord)* when launching Discord from the Dock...
