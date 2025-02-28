From: "c4lliope" <c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [upgrade] zoxide -> 0.9.7
Date: Fri, 28 Feb 2025 02:03:25 +0000
Message-ID: <385698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385698
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repairs an issue in code produced by `zoxide init nushell`. see https://github.com/ajeetdsouza/zoxide/releases/tag/v0.9.7

I'm unsure how rust packages usually go, I made no change to `cargoHash` regardless of a local build error using `.overrideAttrs`.

ping
- @ysndr
- @cole-h
- @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385698
base-commit: 1f82f2aea88e9756fd4998e8d7ca07e950a748e1
