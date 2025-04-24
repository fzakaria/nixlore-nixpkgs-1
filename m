From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_code-cursor_0.48.9_=E2=86=92_0.49.5?=
Date: Thu, 24 Apr 2025 16:57:02 +0000
Message-ID: <400805.c2828278247@nixpkgs.nixlore.dev>
In-Reply-To: <400805@nixpkgs.nixlore.dev>
References: <400805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400805#issuecomment-2828278247
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's why the prerelease channel presents problems:
1. It changes much faster than nixpkgs' review process. Assume I had published 0.49.4 yesterday. With luck, it would be reviewed and merged overnight. 
2. But then, it would take at least 3 days (and more like 5-7 right now) to show up on nixpkgs-unstable.
3. But by then, you would want 0.49.5 or later. So we would repeat the process.
4. You'd probably be unsatisfied.

Also:

5. Cursor has been known to release Linux and Darwin on different versions. Nixpkgs expects all platforms to be on the same version (so an update to latest might not be possible).
6. Cursor has been known to delete older prereleases when a new one ships. So, a 0.49.4 (or 0.45.5) PR could be accepted and then fail to build due to a missing source package. It's happened multiple times before.
7. Prereleases frequently introduce new bugs that take time to troubleshoot and work around.
8. I'm a single *volunteer* maintainer who has a business to run.
