From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/libfprint-focaltech
Date: Sat, 03 May 2025 11:23:47 +0000
Message-ID: <397758.c2848578847@nixpkgs.nixlore.dev>
In-Reply-To: <397758@nixpkgs.nixlore.dev>
References: <397758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397758#issuecomment-2848578847
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, agreed, It's a niche use-case for Nixpkgs, and would be best suited for `nixos-hardware`.

Also, the same driver is useful for the GPD Duo, which I'm working on a module for `nixos-hardware` - propose OP makes a PR to `nixos-hardware` for a module called `gpd-common-fingerprint`, or something similar.

Maybe worth closing as wontfix?
