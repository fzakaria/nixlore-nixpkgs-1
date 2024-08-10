From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-24.05] google-chrome: 127.0.6533.89 -> 127.0.6533.100
Date: Sat, 10 Aug 2024 16:27:02 +0000
Message-ID: <333722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333722
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports #332229 to 24.05, which includes a security update for Google Chrome, and a slight refactoring that introduces Darwin support. I'd not normally backport the Darwin change, but without it, it'll make future version backports much more painful!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333722
base-commit: 2423f0097ef41b7bf56c4319c649c8a7ef2e4e50
