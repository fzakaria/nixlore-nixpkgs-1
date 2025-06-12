From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make CI fail when existing attributes are redefined as aliases
Date: Thu, 12 Jun 2025 20:16:23 +0000
Message-ID: <416240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue tracks https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2902191853 and thus https://github.com/NixOS/nixpkgs/pull/409843#issue-3084204776.

In the related PR, some aliases were introduced to shadow an existing top-level attribute from `all-packages`. This is supposed to fail, but apparently didn't do so consistently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416240
