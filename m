From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [24.11] invidious: cleanup, fix video streaming
Date: Mon, 02 Dec 2024 12:54:03 +0000
Message-ID: <361075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361075
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport #356256 & #360926.

Since we probably need to backport more fixes in the future when Youtube decides to break stuff, I included the cleanup & format PR to make backporting easier.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361075
base-commit: 878c4f154fbc588d406c9b46cf579fb7957a3999
