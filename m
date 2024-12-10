From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos-option: cleanup and linting"
Date: Tue, 10 Dec 2024 13:30:13 +0000
Message-ID: <363919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363919
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#355748

Breaks installer tests: https://hydra.nixos.org/build/281786140/nixlog/54/tail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/363919
base-commit: 2eccf3129ce1d6a256ad6e477aae691188d225a5
