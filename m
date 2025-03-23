From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bat: fix settings type handling
Date: Sun, 23 Mar 2025 19:53:13 +0000
Message-ID: <392495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392495
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converts configuration values recursively using `toString` instead of manual quoting while maintaining automatic space-handling through the `keyValue` generator. This supports:
- Native number types (0, 3.14)
- Booleans (true/false)
- Nested lists with mixed types
- Existing string behavior with spaces

Closes #392323
Maintainer: @SigmaSquadron

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392495
base-commit: c06d29049f7b9304df7d8d57d8a2baa73e8a5700
