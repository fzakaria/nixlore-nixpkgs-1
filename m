From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "stalwart-mail: use system jemalloc"
Date: Mon, 26 May 2025 18:48:50 +0000
Message-ID: <411201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411201
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#409024

The reason is that rocksdb runs into bugs with it (#411146)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411201
base-commit: d605bf122339315412d0a086e8a0b5c4cbe5aa5b
