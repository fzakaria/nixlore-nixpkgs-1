From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd: fix update script
Date: Mon, 01 Apr 2024 14:14:54 +0000
Message-ID: <300699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300699
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd: fix update script

Will fix: https://r.ryantm.com/log/etcd/2024-03-26.log

(previous version works locally but not when called from a different directory)

CC @SuperSandro2000 @endocrimes @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300699
base-commit: d10eea2199ad812fe8f9da439cafdb8cd0f0d51e
