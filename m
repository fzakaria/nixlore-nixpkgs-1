From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gawkextlib.{errno,gd,haru,lmdb,select}: fix (cross) build
Date: Sun, 19 Jan 2025 13:00:27 +0000
Message-ID: <375045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. #356812

## Things done

- Built on platform(s)
  - [x] x86_64-linux: and cross to aarch64 where possible
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375045
base-commit: 1de0c226e2e9aeb98779304315a4a7fbae228ca7
