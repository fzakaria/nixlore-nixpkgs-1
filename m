From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.systemd: fix build
Date: Mon, 15 Jan 2024 04:48:32 +0000
Message-ID: <281068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281068
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of mass notification, PR continues at: https://github.com/NixOS/nixpkgs/pull/281323
---

PR #239201 broke systemd for musl.

I lack context of patch and I can't reason on code changes. I don't know the correct fix.
So, I **NAIVELY** suggest the simplest workaround:
By disabling the patch, `pkgsMusl.systemd` gets to build again.

PR targets staging because of a build dependency on https://github.com/NixOS/nixpkgs/pull/278994 [not available
in master yet]. Tracking: https://nixpk.gs/pr-tracker.html?pr=278994

Fixes: https://github.com/NixOS/nixpkgs/issues/280738

@flokli @Kloenk @yu-re-ka @risicle @eclairevoyant @nesteroff @flokli @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281068
base-commit: 9716167383fd32d2766ee6ff640ee7b5fa4a0364
