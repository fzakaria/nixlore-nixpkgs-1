From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking bug for code-cursor 0.45.14 -> current
Date: Sun, 23 Mar 2025 23:43:26 +0000
Message-ID: <392555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392555
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cursor team revamped their build process onto a new platform. Since we were downloading directly from the old build platform, this broke our updates.

With the help of @tmm1, we're getting ready to release a new update script and derivation using their update API and new build format.

This bug tracks that progress.

* [x] Investigate breakage with appdownloads.com
* [x] Determine new update path (cursor API)
* [x] Rework update script to use this API
* [x] Test the Linux derivation (rework if needed)
* [x] Test the Darwin derivation (rework if needed)
* [x] Get the same builds for Linux and Darwin
* [x] Submit PR

Closes #386176
PR: TBD

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392555
