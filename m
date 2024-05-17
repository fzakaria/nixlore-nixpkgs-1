From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-23.11] chromedriver,{ungoogled-,}chromium: 124.0.6367.207 -> 125.0.6422.60
Date: Fri, 17 May 2024 01:13:59 +0000
Message-ID: <312328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312328
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #312059 without 81c988db8af8674c8905f3286f058f0456ecb6b8 because we (purposely) didn't backport #310209 either.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/312328
base-commit: 5aab418b48c79823439d0f71b1e1a1c9300cd4fc
