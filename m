From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.24.4 -> 3.25.2
Date: Sat, 10 May 2025 17:51:06 +0000
Message-ID: <405774.r2831004429@nixpkgs.nixlore.dev>
In-Reply-To: <405774@nixpkgs.nixlore.dev>
References: <405774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405774#pullrequestreview-2831004429
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/dda3dcd3fe03e991015e9a74b22d35950f264a54/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [ ] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More:

- [x] Tested `hplipWithPlugin` on `x86_64-linux` with an HP LaserJet 1000 printer, after cherry-picking onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/dda3dcd3fe03e991015e9a74b22d35950f264a54): Package builds fine, NixOS loads firmware into printer as soon as printer is connected via USB, prints beautiful test page.
