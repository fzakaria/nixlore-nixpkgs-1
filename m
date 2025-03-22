From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove titanium, titaniumenv, and titanium-alloy
Date: Sat, 22 Mar 2025 08:32:23 +0000
Message-ID: <363755.c2745141588@nixpkgs.nixlore.dev>
In-Reply-To: <363755@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755#issuecomment-2745141588
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/documentation Given that this was merged here despite another open PR for the same stuff: will there be appropriate, easy-to-spot linking from the NixOS manual to this? Personally, I only found out about this by accident and I'm sure I would've missed it while reading the NixOS release notes of 25.05.

Will you ensure before a release that NixOS-related changes landed in here will be moved appropriately? I'm thinking of e.g. 22ed62c140c44ba2a4324cdee6688b716598be41 (cc @christoph-heiss) & 94e1e0a173482a65bb1a6ca86e95b4265c9e2bc4 (cc @k900).

Also cc @NixOS/nixos-release-managers, this might be something to look for before releasing.
