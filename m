From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xsimd: refactor
Date: Thu, 20 Jun 2024 15:59:51 +0000
Message-ID: <321281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321281
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xsimd: refactor

- Move to by-name
- Add strictDeps
- Add update script
- Apply nixfmt
- Add meta.changelog
- Remove nested with
- Order attributes by phases order
- Order elements of attrs by alphabetical order

CC @tobim @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321281
base-commit: 45bddb3066902e76944d8eee8a5996031e1abc52
