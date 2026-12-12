From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] colmena: 0.4.0 -> 0.5.0
Date: Sat, 12 Dec 2026 11:05:40 +0000
Message-ID: <597706.c7650438642@nixpkgs.nixlore.dev>
In-Reply-To: <597706@nixpkgs.nixlore.dev>
References: <597706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597706#issuecomment-7650438642
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc there shouldnt be any breaking changes in 0.4 to 0.5 bump

just to confirm are you overriding colmena with lix? asking bc i tried searching colmena in your config

https://github.com/Atemu/nixos-config/blob/609f6fba649e50cf8a2fbc3a6ee8e3f6707cc552/modules/overlays/module.nix#L18

IMHO as maintainer, i currently dont have capacity to "officially" provide lix support for colmena but this change for majority of the stable users using the stock packaging shouldn't see any difference
