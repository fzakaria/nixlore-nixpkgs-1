From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconsistent override mechanisms
Date: Mon, 18 Jul 2022 20:15:26 +0000
Message-ID: <295046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295046
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

There's too many ways to override packages and they're confusing users. This includes overlays, `.override`, `.overrideAttrs`, `.extend`, `.overrideScope'`, `overrideDerivation`, `packageOverrides` and probably more, each of which is needed for very specific use cases. Knowing which one is the right one to use is very hard and typically requires reading the nixpkgs source code.

**Goal**

This issue is done when users aren't confused anymore about overrides.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295046
