From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.spidermonkey_115: fix build
Date: Mon, 22 Jan 2024 15:03:56 +0000
Message-ID: <282923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282923
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl.spidermonkey_115: fix build

- Fixes musl build for: spidermonkey_115, spidermonkey_102, spidermonkey_91
- Mark musl build broken for: spidermonkey_78 (needs a different patch)

Cherry-picks:
* ca61705dbaafc3bdc45907027bfdc5ce95917b2e dbus_cplusplus: add musl and darwin support (#282696)
* 3d8c27d4f999bb3d929d4bfd8dd49e338060a5ef openexr: 2.5.8 -> 2.5.10 (#278994) ([tracking](https://nixpk.gs/pr-tracker.html?pr=278994))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282923
base-commit: 357c9001399d12b2d2b81177dd9cf47a04a16bd2
