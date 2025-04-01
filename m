From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sstp: fix server certificate verification
Date: Tue, 01 Apr 2025 17:48:07 +0000
Message-ID: <395241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395241
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added automatic `--ca-cert` flag pointing to NixOS's certificate bundle
- Fixed SSL verification failures 
- Wraps the correct binary path in `sbin/` instead of `bin/`

Closes #395206

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395241
base-commit: 190060a0647d91d82e425c0287759035312cc879
