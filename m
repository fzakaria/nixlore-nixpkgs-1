From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus containers nor VMs have networking
Date: Tue, 21 May 2024 11:38:21 +0000
Message-ID: <312229.c2122437170@nixpkgs.nixlore.dev>
In-Reply-To: <312229@nixpkgs.nixlore.dev>
References: <312229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312229#issuecomment-2122437170
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added `networking.firewall.trustedInterfaces = ["incusbr0"];` to my configuration.nix but still no network inside the VM. I have followed the instructions as given here so far: 

It seems like there are many more people with issues, some say it's related to docker:

* https://discourse.nixos.org/t/starting-incus-container-results-in-no-network-inside-the-container/40155
* posted earlier: https://github.com/lxc/incus/issues/525

I have done the manual initialization (in instructions here https://linuxcontainers.org/incus/docs/main/installing/), perhaps I should try the NixOS build-in one.
