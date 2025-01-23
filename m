From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/k3s: add `autoDisable` option
Date: Thu, 23 Jan 2025 15:50:37 +0000
Message-ID: <376161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376161
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently users are expected to manually set `--disable` flags accordingly, if they want to uninstall auto deploying content that they installed via the k3s module. A new `autoDisable` option could set the flags automatically, if `enable = false` for auto deploying content.

Further information: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1926742201

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376161
