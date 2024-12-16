From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "prefetch-npm-deps: check response status and fail on error"
Date: Mon, 16 Dec 2024 18:03:22 +0000
Message-ID: <365658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#297863

Moving to `staging-next`.  It's actually a significant rebuild now.
```
744 x86_64-darwin
4124 x86_64-linux
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365658
base-commit: c7dcafcc2330323721d5a7bbbf3425be66c41d8a
