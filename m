From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut 21.09.20 crash to desktop (NixOS 23.11)
Date: Thu, 22 Feb 2024 20:35:46 +0000
Message-ID: <290687.c1960272566@nixpkgs.nixlore.dev>
In-Reply-To: <290687@nixpkgs.nixlore.dev>
References: <290687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290687#issuecomment-1960272566
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this.

This bug does not occur in nixos-unstable (shotcut-24.01.31 or later), so I'd just run `nix run nixpkgs/nixos-unstable#shotcut` and be happy. Or wait for 24.05, or backport the shotcut updates to 23.11. I'm not sure what's the preferred policy in NixOS.
