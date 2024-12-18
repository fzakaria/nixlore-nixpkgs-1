From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tremor-rs: fix errors caused by new warning
Date: Wed, 18 Dec 2024 07:12:36 +0000
Message-ID: <366089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #365909

The previous replacement of `deny(warnings)` to `warn(warnings)` was a bit silly, so I decided to just remove the statement.

I checked the other uses of `deny(...)`, they are all harmless (as in, either clippy or a specific lint).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366089
base-commit: 43001f1cdf2f9fbb8c15a1d95d1392a3f581f276
