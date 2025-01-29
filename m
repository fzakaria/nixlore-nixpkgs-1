From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow "package" key in Cargo.toml dependencies
Date: Wed, 29 Jan 2025 10:21:54 +0000
Message-ID: <377721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377721
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies in Cargo.toml have a "package" key, which serves as an alias:
```
foo = { package = "original-name" ... }
```

The change in this script allows for such key to be supported (no specific action to take except to copy the key to te final value)

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/377721
base-commit: eafe472381f5f862152ddf8a02d8582f5a828750
