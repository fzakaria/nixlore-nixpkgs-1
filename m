From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build NixOS manual on staging
Date: Thu, 12 Jun 2025 20:21:12 +0000
Message-ID: <416241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416241
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #412102 we started building the Nixpkgs manual on staging branches, too, by using the pinned nixpkgs instance as a base.

Doing this for the NixOS manual, too, would:
- Prevent regressions for the manual introduced on those branches
- Improve local `devmode` experience when developing on branches targeting staging
- Build options on staging to finish #355847 per https://github.com/NixOS/nixpkgs/pull/360876#discussion_r1865871860

Before we can start building the manual on staging, we'll need a refactor of the nixos-manual expression, similar to #311459. @philiptaron [has that on his todo list](https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2923674145).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416241
