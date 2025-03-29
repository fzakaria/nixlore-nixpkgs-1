From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 29 Mar 2025 07:17:25 +0000
Message-ID: <393287.c2763205428@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2763205428
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the preference be to have the following?
>  - The Limine install script changes in a single commit, with `nixos/limine:` as the commit prefix
>  - The Xen module & build support changes in a single commit, with `nixos/xen:` as the commit prefix
>  
>  I originally had this as two PRs, one for the Xen + BootSpec changes and the other for the Limine changes to avoid this kind of thing, but if there's an established preference for how to handle it, I'm happy to re-order and squash the commits into whichever configuration is typical?

Number of comments aren't that important as long as it's sensical, you can create as many commits as necessary but fixup commits (e.g. `limine: Fix typo`) are not preferred. `nixos/limine:` prefix is needed yes, similarly for Xen probs.

The Xen changes (at least the bootspec changes) should be applied before Limine changes.
