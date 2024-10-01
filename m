From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.10 -> 2.4.11
Date: Tue, 01 Oct 2024 19:21:12 +0000
Message-ID: <345553.c2386779226@nixpkgs.nixlore.dev>
In-Reply-To: <345553@nixpkgs.nixlore.dev>
References: <345553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345553#issuecomment-2386779226
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/7e98947ab39b148d2431b33fa16b523834af8e26/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [ ] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More

- [x] `cups.tests` and all `nixosTests.cups-pdf` build/succeed (tested after cherry-picking the commit onto [a recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/71e91c409d1e654808b2621f28a327acfdad8dc2)
- [x] `cups.tests` still build/succeed after cherry-picking onto the branch of https://github.com/NixOS/nixpkgs/pull/338193 (this includes the `cups-pdf` vm test)

##### Comments

Unfortunatelly, I currently cannot test on real hardware, but vm tests show that cups stil accepts and forwards print jobs as it should.  I approve!
