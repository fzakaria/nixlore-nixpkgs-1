From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.28.17 -> 2.0.1
Date: Tue, 26 Nov 2024 21:01:01 +0000
Message-ID: <358724.r2462644790@nixpkgs.nixlore.dev>
In-Reply-To: <358724@nixpkgs.nixlore.dev>
References: <358724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358724#pullrequestreview-2462644790
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for untangling this!

We might need to remove `NetCUPS` from the deps of `ocsinventory-agent` and mark `NetCUPS` as broken. Alternatively, and maybe a better solution, Ubuntu seems to carry a compatibility patch for NetCUPS we might be able to apply, see https://git.launchpad.net/ubuntu/+source/libnet-cups-perl/tree/debian/patches/cupsfilters-2.0.patch?id=a47b8df8551853c12a7f965ae60bb52333883c88

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358724`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- ocsinventory-agent
- ocsinventory-agent.devdoc
- perl538Packages.NetCUPS
- perl538Packages.NetCUPS.devdoc
- perl540Packages.NetCUPS
- perl540Packages.NetCUPS.devdoc

  :white_check_mark: 10 packages built:

- cups-browsed
- cups-filters
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- libcupsfilters
- libppd
- ptouch-driver
- splix
- system-config-printer
