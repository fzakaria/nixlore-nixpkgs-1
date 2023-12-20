From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Wed, 20 Dec 2023 15:52:34 +0000
Message-ID: <265783.c1864724367@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1864724367
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why but this started failing to build on my "local" version (https://gitlab.skynet.ie/compsoc1/skynet/nixos/-/jobs/2497)

What seemed to fix this was ``postPatch`` being changed to ``patch``.   
I have no idea why this fixed it or what implications this may have.   
Thoughts?

Edit: most likely because I was using the master branch of nixpkgs and not ``nixos-unstable``
