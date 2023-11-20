From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.05] sqlite: 3.41.2 -> 3.43.2
Date: Mon, 20 Nov 2023 18:08:14 +0000
Message-ID: <268787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268787
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of unstable's sqlite version.

I ran into a nasty query bug which happens after 1.40 somewhere and upgrading sqlite fixed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268787
base-commit: 2d4e37ca1a9a2401842e8dfcb1e5e983b8e8536c
