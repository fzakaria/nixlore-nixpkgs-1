From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Fri, 05 Jan 2024 07:38:26 +0000
Message-ID: <268394.c1878252393@nixpkgs.nixlore.dev>
In-Reply-To: <268394@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#issuecomment-1878252393
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm adding the [DRBD out-of-tree driver](https://github.com/birkb/nixpkgs/blob/drbd-kernel-module/pkgs/os-specific/linux/drbd/driver.nix) and `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` reports `linux_testing_bcachefs` as only failing kernel.

```
patching file lib/generic-radix-tree.c
Hunk #2 FAILED at 167.
Hunk #3 FAILED at 185.
Hunk #4 succeeded at 213 (offset 11 lines).
2 out of 4 hunks FAILED -- saving rejects to file lib/generic-radix-tree.c.rej
```

How can i define the linux_testing_bcachefs kernel in the `meta.broken` of the my package definition?
