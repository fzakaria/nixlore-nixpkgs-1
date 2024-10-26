From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 26 Oct 2024 14:39:44 +0000
Message-ID: <348588.c2439605543@nixpkgs.nixlore.dev>
In-Reply-To: <348588@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#issuecomment-2439605543
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, I'm also not sure that we have the unit file in the right location in the derivation output. I thought they had to be in `lib`, I'm not sure if they are also picked up correctly from `etc`.

I just had a look at the source, and `lib/` and `etc/` are treated in the same way, so I think this is fine.
