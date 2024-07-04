From: "harrys522" <harrys522@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Merge nixpkgs into xnodepkgs
Date: Thu, 04 Jul 2024 06:35:03 +0000
Message-ID: <324496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324496
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
While we have this we'll need to merge the master HEAD of nixpkgs into dev for the regreSSHion patch to avoid having every XnodeOS system's openssh be vulnerable. There are also recent packages such as open-webui that we want to support.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324496
base-commit: 61684d356e41c97f80087e89659283d00fe032ab
