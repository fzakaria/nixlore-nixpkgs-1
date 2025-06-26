From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drupal: implement passthru.updateScipt to target specific release tags
Date: Thu, 26 Jun 2025 16:18:21 +0000
Message-ID: <420277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420277
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past, we had to close a few automated updates of the Drupal package because they targeted the most recent release tag, which wasn't always the most up-to-date tag for the 11.x series.

https://github.com/NixOS/nixpkgs/pull/417379
https://github.com/NixOS/nixpkgs/pull/414623

Ideally, we should be able to side-step this issue from happening again by creating an updater script.

This should be a fairly minor fix and isn't urgent by any means.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420277
