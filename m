From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to launch Plasma wayland session
Date: Mon, 18 Nov 2024 08:31:16 +0000
Message-ID: <355533.c2482265791@nixpkgs.nixlore.dev>
In-Reply-To: <355533@nixpkgs.nixlore.dev>
References: <355533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355533#issuecomment-2482265791
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also had problem with plasma 6 solution was: Migrate from stable to unstable channel
> 

I'm already using the unstable in my flake and seeing this on two different x86_64 and one aarch64 machines, all running Plasma6.

Direct links to my flake:

- https://git.sr.ht/~vendion/vendionOS/tree/master/item/hosts/common/optional/services/sddm.nix
- https://git.sr.ht/~vendion/vendionOS/tree/master/item/hosts/common/optional/kde.nix
