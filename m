From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Cargo.lock files point to removed git repos
Date: Mon, 24 Mar 2025 23:13:23 +0000
Message-ID: <392903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392903
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one package left that I know of that points to a dead git repo in its Cargo.lock lockfile. 
- `quickwit` needs https://github.com/quickwit-oss/pulsar-rs
  - nixpkgs PR: https://github.com/NixOS/nixpkgs/pull/394720

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392903
