From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: make checkDependencyList tolerate null deps
Date: Tue, 23 Apr 2024 16:22:42 +0000
Message-ID: <306320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306320
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Looks like a bug or deadcode i.e.
The null check should got first must be dropped at all because `isDerivation` is not null safe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306320
base-commit: dc8faea60f3ad19d6fb56963662d0ac4d6b8cf7d
