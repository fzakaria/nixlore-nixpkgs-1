From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.28.17 -> 2.0.1
Date: Thu, 28 Nov 2024 17:16:34 +0000
Message-ID: <358724.r2468619267@nixpkgs.nixlore.dev>
In-Reply-To: <358724@nixpkgs.nixlore.dev>
References: <358724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358724#pullrequestreview-2468619267
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks good to me. Ideally I would prefer if someone using cups regularly could do a quick functional test before merging.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358724`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 16 packages built:

- cups-browsed
- cups-filters
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- libcupsfilters
- libppd
- ocsinventory-agent
- ocsinventory-agent.devdoc
- perl538Packages.NetCUPS
- perl538Packages.NetCUPS.devdoc
- perl540Packages.NetCUPS
- perl540Packages.NetCUPS.devdoc
- ptouch-driver
- splix
- system-config-printer

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
