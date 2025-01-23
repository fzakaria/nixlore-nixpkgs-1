From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chainsaw: source hash has changed
Date: Thu, 23 Jan 2025 11:36:20 +0000
Message-ID: <376082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376082
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/WithSecureLabs/chainsaw/issues/197.

I tried just updating to the new hash, or the latest release, but the tests now fail, so fixing this will require some investigation from the package maintainer.

Since upstream is apparently willing to force push tags, it might make sense to switch to specifying exact commit hash for this package.

@fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376082
