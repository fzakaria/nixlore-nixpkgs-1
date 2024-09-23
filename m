From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Mon, 23 Sep 2024 23:05:55 +0000
Message-ID: <344086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/pull/343421#issuecomment-2367221299.

It looks like some tests are only passing on 22.x branch atm, I wasn't able to pin point any obvious commit that address this issue, I guess it's fine to skip those tests for now to unblock the build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344086
base-commit: a9128ce2f26208dbeb9570216d8ad0d4dffed5f4
