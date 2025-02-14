From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment"
Date: Fri, 14 Feb 2025 08:05:10 +0000
Message-ID: <381977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381977
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#368391

This massively increases the closure size of things that depend on Playwright and bring their own browser, or except the user to bring one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381977
base-commit: cc4f79fdd2d8fc13890deed0a32a795f215afb4b
