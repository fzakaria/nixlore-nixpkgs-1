From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] [staging] perl-updates post 25.11
Date: Sat, 19 Oct 2024 11:18:57 +0000
Message-ID: <349743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349743
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Only keep one `perl`
  - Remove `perl538`
  - Rename `perl540` to `perl5`
  - Fix misc refs to specific versions of `perl` and `perlPackages`
  - Keeping support for multiple `perl` interpreters for perl7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349743
base-commit: 9a9c2c5c59aec1f56de3b164ef9844bfc3bb0182
