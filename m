From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] erlang: limited upkeep
Date: Tue, 04 Jun 2024 22:34:03 +0000
Message-ID: <317311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

erlang: limited upkeep

Fixes #290871

I've reduced the scope of this PR to:

* rabbitmq-server: 3.12.13 -> 3.13.3
* lfe: 2.1.3 -> 2.1.4
* erlang_27: fix missing reference
* erlang_{24,25,26}_{odbc,javac,odbc_javac}: remove

---
GitHub: https://github.com/NixOS/nixpkgs/pull/317311
base-commit: 661efde2dcb4d57012ae9377b986690a61a0a195
