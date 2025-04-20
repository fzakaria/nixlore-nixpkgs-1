From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/documentation: add an option to enable the nixpkgs manual locally
Date: Sun, 20 Apr 2025 19:19:21 +0000
Message-ID: <400374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400374
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is already the case for the NixOS manual, which creates a desktop entry and allows accessing the manual locally, I suggest doing the same for the nixpkgs manual. It could go under `documentation.nixpkgs.enable` or similar. It would also create a `nixpkgs-manual` command, achieving the same behavior as `nixos-manual`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400374
