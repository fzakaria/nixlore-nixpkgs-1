From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.astropy: disable flaky test
Date: Sun, 19 Jan 2025 11:49:20 +0000
Message-ID: <375032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375032
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously failed: https://paste.fliegendewurst.eu/jOoXaa.log
`Unreliable test timings! On an initial run, this test took 250.35ms, which exceeded the deadline of 200.00ms, but on a subsequent run it took 6.60 ms, which did not. If you expect this sort of variability in your test timings, consider turning deadlines off for this test by setting deadline=None.`

I don't see where to set `deadline=None`. I tried `--disable-deadlines` which did not work.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375032
base-commit: d8d3d5f5ded480b81e3760b169a029c2689d4335
