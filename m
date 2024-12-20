From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] csdr: fix build with GCC 14 for ARM
Date: Fri, 20 Dec 2024 10:02:40 +0000
Message-ID: <366762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366762
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logging function is only used on ARM, but only ever defined in another file.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: regular build, cross build to ARM
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366762
base-commit: 59ce48c98b4794da1a7bc3971563b82af70f3afd
