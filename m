From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: use nix coredns package by default
Date: Wed, 08 Oct 2025 05:17:11 +0000
Message-ID: <424296.c3379601176@nixpkgs.nixlore.dev>
In-Reply-To: <424296@nixpkgs.nixlore.dev>
References: <424296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424296#issuecomment-3379601176
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see that it has ca-certificates and libcap. I don't know for what usecase Coredns would need that? But CoreDNS is kind of a swiss army knife. We can add pkgs.libcap and pkgs.cacert? What do you think? :) IMHO... As the _default_ for nixos/kubernetes, this is fine. Users can always override the with a custom image if they need more features.

Yeah I think this is fine for now but if we see breakage with certs or capabilities than we should add those packages and configure accordingly.

I can't actually approve this, but :+1:
