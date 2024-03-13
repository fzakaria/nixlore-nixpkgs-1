From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Wed, 13 Mar 2024 11:38:05 +0000
Message-ID: <293312.c1994180961@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1994180961
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides, we have lots of packages where the source isn't available anymore (or never was, proprietary software anyone?).

For packages that are open source and the source is not available anymore, we should strive to remove them. Unmaintained software is a maintenance burden and we already have way too many packages in nixpkgs, IMO.

For proprietary software, AFAIK we generally have either of those 2 approaches:
- We have a derivation that uses `requireFile` and let the user download the software themselves
- The derivation itself downloads the source if possible

The first approach is really difficult to check if the source is still available, while the second one AFAIK people generally works to keep it up-to-date or at least available, so I don't see much of the issue here.
