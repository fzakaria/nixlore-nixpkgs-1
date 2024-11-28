From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.nbmake: disable unreliable tests
Date: Thu, 28 Nov 2024 15:28:35 +0000
Message-ID: <359867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359867
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are highly unreliable. See https://github.com/treebeardtech/nbmake/issues/129

I would estimate >= 50% of test runs simply fail for no real reason.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359867
base-commit: 0f2cb3ba10d878084e037c3430c2301bcaa01125
