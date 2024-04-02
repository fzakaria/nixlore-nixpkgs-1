From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix for pyparsing 3.1.2
Date: Tue, 02 Apr 2024 14:03:47 +0000
Message-ID: <300887.c2032135409@nixpkgs.nixlore.dev>
In-Reply-To: <300887@nixpkgs.nixlore.dev>
References: <300887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300887#issuecomment-2032135409
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I found:
- https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix
- https://github.com/NixOS/nixpkgs/pull/269674

The Nixpkgs manual (first link) actually says we should only activate `qtwayland` on Linux-based systems... but I just checked the Nixpkgs repository and many times, it is just included as is.
