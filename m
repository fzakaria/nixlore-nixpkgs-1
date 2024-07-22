From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "glew: default enableEGL to true"
Date: Mon, 22 Jul 2024 21:26:47 +0000
Message-ID: <329247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329247
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#328907

Broke mangohud, and possibly all of X11 in general? Needs more investigation either way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329247
base-commit: 12100837a815473e96c9c86fdacf6e88d0e6b113
