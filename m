From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use nix 2.24 for eval ci task
Date: Thu, 21 Nov 2024 08:11:04 +0000
Message-ID: <357805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently seeing occasional "Stack overflows". Nix 2.24 has a better mechanism for detecting stack overflows because it's not using the segfault handler to primarily detect it:

Depends on https://github.com/NixOS/nixpkgs/pull/357753

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357805
base-commit: 2e877e8d91c690a28b6c8d9b4b903d4df41f2cda
