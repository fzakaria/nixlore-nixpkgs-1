From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: consistently prefer and lead with cargoHash over cargoSha256
Date: Thu, 08 Feb 2024 23:46:27 +0000
Message-ID: <287331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287331
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Consistently prefer `cargoHash` over `cargoSha256`.

The previous text did mention `cargoHash` should be preferred, but it was kind of hidden at the end of a paragraph and the long sentence required a little careful reading. This updates to make it more clear more early, and rewords the reasoning slightly.

I also updated all mentions of both hash attributes to always start with `cargoHash` before `cargoSha256` to help drive home that `cargoHash` is preferred, and `cargoSha256` is more of a legacy supported attribute.

---

Arises from this conversation with @kirillrdy where I needed some basic guidance on what to choose and why.
- https://github.com/NixOS/nixpkgs/pull/287165#discussion_r1482702269

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287331
base-commit: c08fd7c1688c06ad84d79cb7aed70ca2bdf71e1f
