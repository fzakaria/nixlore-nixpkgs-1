From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fileshare: fix build with GCC 14, misc. cleanup
Date: Fri, 03 Jan 2025 13:30:51 +0000
Message-ID: <370598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370598
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. #356812

## Things done

- Built on platform(s)
  - [x] x86_64-linux: and cross to aarch64, I think
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370598
base-commit: ed738b515f7291582a4913b0bf8f88df3a203368
