From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] update fishnet to 2.9.3, use pre-compiled binaries
Date: Mon, 29 Jul 2024 13:32:18 +0000
Message-ID: <330860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330860
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update fishnet to latest version 2.9.3:
https://github.com/lichess-org/fishnet/releases/tag/v2.9.3

Also switch to pre-compiled binaries. Compiling fishnet and its stockfish flavours takes 6 minutes on a powerful PC.


- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330860
base-commit: 7feaafb5f1dea9eb74186d8c40c2f6c095904429
