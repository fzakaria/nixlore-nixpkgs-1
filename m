From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.05] bs-platform: remove
Date: Mon, 29 Jul 2024 14:52:42 +0000
Message-ID: <330875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330875
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed from nixpkgs at #330847

Package is broken at `release-24.05`. And removed from unstable.
Currently uses build resources for no good reason.

I know we shouldn't back-port removals, but I don't see a good reason for keeping this. It does not work as it is and no one will fix it (not the right call).

I think, we should normalize this kind of situation. A package that is removed from unstable and broken at stable should be removed from stable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330875
base-commit: fc2fc8149840a12fa4be275681fb8a93a86d7f42
