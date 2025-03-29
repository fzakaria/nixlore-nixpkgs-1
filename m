From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libndctl: fix musl build
Date: Sat, 29 Mar 2025 23:05:21 +0000
Message-ID: <394459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394459
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically this patch will leak the first argument passed to daxctl, so I made it optional. But it is a short-running CLI tool it doesn't matter much.

Upstream PR https://github.com/pmem/ndctl/pull/263

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394459
base-commit: 1e38b9309c913c4bbf25a0b52946f5893498f2da
