From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 22:27:19 +0000
Message-ID: <392817.c2759670823@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#issuecomment-2759670823
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > after testing it on my NixOS machine and another archlinux machine that runs with nix
> 
> Right. NixOS module system knows that we should install udev rules to `/etc` when installing the system, whereas Nix package manager on other distros may just install the rules to existing /lib if we don't explicitly tell it to.

@JohnRTitor  Yes I think I couldn't also get it working in NixOS because the /lib udev rules don't get copied to /etc/udev and applied as rules. So instead of duplicating the logic I decided to move it to `/etc`. I think this approach is good enough, let me know if you'd like a different specific solution and I'll do it. I'd like this PR to be approved & merged, after all ;)
