From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Fri, 12 Apr 2024 22:27:12 +0000
Message-ID: <295363.c2052637937@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2052637937
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you tweak K3s nixos test to reproduce the problem?

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/k3s/single-node.nix

At nixpkgs repository, to execute test:
> nix build .#k3s.passthru.tests.single-node
