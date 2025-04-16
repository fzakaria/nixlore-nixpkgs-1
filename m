From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/greetd: move to submodules for multiple VTs
Date: Wed, 16 Apr 2025 13:48:20 +0000
Message-ID: <399218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetd is not a global daemon for managing VTs but manages individual VTs, like getty.

I think we should break compability and make `services.getty` an attrset of VT numbers to configurations.
Maybe more people are using it than I realize but I think anything in between would be more confusing than helpful.

Related: #356366

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399218
