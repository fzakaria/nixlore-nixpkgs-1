From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.gitea: add extraRootConfig
Date: Mon, 25 Dec 2023 03:59:22 +0000
Message-ID: <276615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276615
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

extraConfig is amended to the bottom of the configuration file, meaning that there previously existed no mechanism to emit top-level options (which is required in some cases). Add extraRootConfig to expose this functionality.

closes https://github.com/NixOS/nixpkgs/issues/276577

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276615
base-commit: 589aab59f1e2d1916fd601603d79414b3ce9129c
