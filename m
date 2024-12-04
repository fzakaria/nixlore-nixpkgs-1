From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mixxx: fix source hash
Date: Wed, 04 Dec 2024 10:05:58 +0000
Message-ID: <361718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream must have sneakily replaced the tagged version.
Or... the previous update was somehow done incorrectly, as ofborg almost immediately observed the hash mismatch.

Fixes #361702

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361718
base-commit: da8a7c69e70fe5ac052a098732f16e15dce4447a
