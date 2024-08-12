From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ceph-csi: refactor, migrate to by-name
Date: Mon, 12 Aug 2024 20:09:27 +0000
Message-ID: <334221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334221
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ceph-csi:
  - migrate to pkgs/by-name
  - refactor:
    - migrate sha256 to hash
    - add install runHook
    - order derivation by phases order, attrs by alphabetical order
    - enable strictDeps
    - meta: add changelog, downloadPage, remove nested with
  - nixfmt format

CC @johanot

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334221
base-commit: d2812bd4a867d367225892058d8b6b613dcf70f9
