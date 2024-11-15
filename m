From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pass index to submodule if using listOf
Date: Fri, 15 Nov 2024 15:11:48 +0000
Message-ID: <356194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356194
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
bla = mkOption {
  type = listOf (submodule ({ index }: {
  }));
};
```

this sadly does not work, it would be nice if it does :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356194
