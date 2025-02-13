From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.lze: 0.7.9 -> 0.7.11
Date: Thu, 13 Feb 2025 08:42:10 +0000
Message-ID: <381683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381683
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found, tested, and fixed a bug involving 2 plugins registered for loading on same command when one is marked as a dependency of the other. (0.7.10)

@PerchunPak Are updates still fine? Its just adding new ones that is the issue correct?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381683
base-commit: 3da8f728859e8f110d010d2ed4871ba2b38e9ada
