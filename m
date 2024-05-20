From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce duplication in OpenJDK derivations
Date: Mon, 20 May 2024 19:28:14 +0000
Message-ID: <313212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313212
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/313216


## Issue description


There is significant duplication across the various `openjdk/${version}.nix` files. To address this, I propose creating a helper function to abstract the common logic.

In addition, I've observed that some of the patches we apply to the OpenJDK code might no longer be necessary in the latest JDK releases. We should review if those patches can be removed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313212
