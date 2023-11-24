From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking Issue] Remaining OpenSSL 1.1 dependents
Date: Fri, 24 Nov 2023 20:51:01 +0000
Message-ID: <269713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269713
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Now that it's clear that OpenSSL 1.1 is EOL to everyone (https://endoflife.date/openssl), we need to take care of the remnants of OpenSSL 1.1.

- [x] home-assistant-chip-core @mweinelt https://github.com/project-chip/connectedhomeip/issues/25688
- [x] osquery @nlewo @RaitoBezarius a91ac78a36c868998948594c26e3d6ed93010b3e
- [x] Ruby @ajs124 
- [x] Viber @SimonBrandner @prtzl https://github.com/NixOS/nixpkgs/pull/323215
- [x] AWS workspace @dylanmtaylor @mausch https://github.com/NixOS/nixpkgs/pull/396863
- [x] PHP legacy extension @RaitoBezarius https://github.com/NixOS/nixpkgs/pull/448352
- [x] PHP's relay package @ostrolucky #270128
- [x] Lisp's `cl-async-ssl` @Uthar https://github.com/NixOS/nixpkgs/pull/309696
- [x] paddlepaddle @happysalada https://github.com/NixOS/nixpkgs/pull/415202
- [x] pcsc-safenet @charles-dyfis-net https://github.com/NixOS/nixpkgs/pull/355186
- [x] sgx-sdk @blitz #254845
- [x] sublimetext4 @jtojnar @wmertens @demin-dmitriy @zimbatm https://github.com/NixOS/nixpkgs/pull/531298 https://github.com/sublimehq/sublime_text/issues/5984
- [x] runescape launcher: no maintainer https://github.com/NixOS/nixpkgs/pull/493649
- [x] quickbms: no maintainer https://github.com/NixOS/nixpkgs/pull/407888
- [x] wraith @ajs124 @elitak https://github.com/NixOS/nixpkgs/pull/478457
- [x] kore @JohnMH #292644
- [x] wkhtmltopdf-bin @kalbasit @nbr 
- [x] mrustc's bootstrap @progval @r-burns 
- [x] archiveopteryx @phunehehe #270449
- [x] bip: no maintainer #271248
- [x] azurecli.extensions.confcom @miampf https://github.com/NixOS/nixpkgs/pull/496948
- [x] bolt-launcher with RS3 @nezia1 @JasperSurmont @iedame https://github.com/NixOS/nixpkgs/pull/531289
- [x] [openssl Ruby gem](https://github.com/NixOS/nixpkgs/blob/99333409e7d50ce9b6a46cfab453f18bf54f9bda/pkgs/development/ruby-modules/gem-config/default.nix#L853-L856) https://github.com/NixOS/nixpkgs/pull/493615


If those dependencies are not migrated one month before 2 months before the next release process starts, I propose to remove them from nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269713
