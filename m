From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to create a docker image with runAsRoot
Date: Tue, 23 Jul 2024 23:38:42 +0000
Message-ID: <325308.c2246519519@nixpkgs.nixlore.dev>
In-Reply-To: <325308@nixpkgs.nixlore.dev>
References: <325308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325308#issuecomment-2246519519
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-sun-will-rise-tomorrow

sorry for the complexity, that repo has quite a few machines and bells and whistles. Tried to reduce it some, still seeing the same behavior when i run the below with this new repo.

Steps to reproduce the behavior:
1. clone [this repo](https://github.com/ahuston-0/docker-build-mvp)
1. `sudo nix build .#nixosConfigurations.test-machine.config.system.build.toplevel --verbose`
1. build fails while trying to set up VM

https://github.com/ahuston-0/docker-build-mvp
