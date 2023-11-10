From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Known `fetchpatch` and `fetchpatch2` issues
Date: Fri, 10 Nov 2023 00:32:00 +0000
Message-ID: <266556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266556
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating this tracking issue in case a `fetchpatch3` ever gets made. These are notable issues in the `fetchpatch{,2}` normalization:

* [x] https://github.com/twaugh/patchutils/issues/22
  * #32084
* [x] https://github.com/twaugh/patchutils/issues/59
* [ ] https://github.com/NixOS/nixpkgs/issues/204320
* [ ] https://github.com/NixOS/nixpkgs/issues/257446

fixes found in the wild:

* https://github.com/anduril/jetpack-nixos/commit/8bf417eb6c8ebe61de31d1c1049dd8bd03856dec

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266556
