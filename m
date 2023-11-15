From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restic doesn't break stale locks
Date: Wed, 15 Nov 2023 15:44:42 +0000
Message-ID: <267690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267690
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Restic locks remote repos, and if the backup is interrupted somehow, the lock doesn't disappear.

The service could run `restic unlock` before running, or maybe make it configurable defaulting to true?

### Notify maintainers

@robryk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267690
