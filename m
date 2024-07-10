From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix creation of Python virtual environments
Date: Wed, 10 Jul 2024 10:29:03 +0000
Message-ID: <326084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326084
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a reapplication of commits  by @cwp from https://github.com/NixOS/nixpkgs/pull/297628, which aimed to fix Python virtualhost creation on top of a newer master.  The original PR was closed after it caused regressions.  The related Discourse discussion is at https://discourse.nixos.org/t/how-to-build-python-virtualenv-with-packages-provided-by-python3-withpackages/24766

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326084
base-commit: f9cf9feff652275646cf45eb7e474a600c605e57
