From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fetching npm deps from multiple lock files
Date: Tue, 03 Jun 2025 05:24:33 +0000
Message-ID: <413487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413487
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to fetch dependency's from multiple lock files during one build.
The way that i think that this could be implemented is making prefetch-npm-deps take either a package lock file or a directory where it would find all of the lock files in it and its directories.
I mainly just created this issue to get feedback on if this is a good idea.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413487
