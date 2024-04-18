From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ncspot: Adjust defaults to upstream
Date: Thu, 18 Apr 2024 12:34:52 +0000
Message-ID: <305038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305038
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Ncspot uses pulseaudio and crossterm as default features.
I adjusted these accordingly.

resolves: https://github.com/hrkfdn/ncspot/issues/1378 (issue does not occur upstream, tested via cargo install)
## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305038
base-commit: bcd0b9f08d4fbb6dbb2c6501f57ff00fbe1256ce
