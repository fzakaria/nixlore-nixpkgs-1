From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpsl cannot be cross-compiled on netbsd
Date: Wed, 25 Sep 2024 12:08:17 +0000
Message-ID: <344423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Because we cannot cross-compile python and libpsl depends on python,
we cannot cross-compile nix to netbsd.

Until this is fixed, we will disable netbsd cross-compilation in the nix package manager repository.

Context: https://github.com/NixOS/nixpkgs/pull/344211

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344423
