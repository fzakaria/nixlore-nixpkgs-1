From: "guskovd" <guskovd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixStatic: build with `withAWS` option
Date: Mon, 29 Apr 2024 07:42:09 +0000
Message-ID: <307675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307675
X-GitHub-Login: guskovd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current version, the `nixStatic` package is built without aws support.

After looking at the code, I realized that there is a `withAWS` option, which is disabled for static builds:

https://github.com/NixOS/nixpkgs/blob/368b2d71b474364c86a67f09b5aeb8e56ebbbeb3/pkgs/tools/package-management/nix/common.nix#L75

Tell me, would it be difficult to enable this option?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307675
