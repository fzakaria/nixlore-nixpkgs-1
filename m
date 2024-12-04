From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Wed, 04 Dec 2024 22:13:23 +0000
Message-ID: <361750.rc1870351036@nixpkgs.nixlore.dev>
In-Reply-To: <361750.patch.1fe9bfe98202@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev> <361750.patch.1fe9bfe98202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#discussion_r1870351036
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd

@r-vdp as I said in the Matrix, using the https://git.sr.ht/~sircmpwn/scdoc here.

I liked that the format serves kind as a documentation itself and it is pretty clear what is happening. It is also kinda niche so I added a summary of the basic syntax, so I think it should be sufficient for most people trying to contribute to start it quickly.

At least, it is much more legible than troff.
