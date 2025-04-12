From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing nixComponents_2_28
Date: Sat, 12 Apr 2025 22:31:49 +0000
Message-ID: <398227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398227
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In current master, nixComponents_2_27 is declared as:

```nix
nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_28.";
```

but nixComponents_2_28 is missing from https://github.com/NixOS/nixpkgs/blob/0f464c0404a6ca8f8d6d2972c76c3514c4ddef0c/pkgs/tools/package-management/nix/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398227
