From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang_27: 27.0.1 -> 27.0
Date: Tue, 16 Jul 2024 11:54:07 +0000
Message-ID: <327631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327631
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts NixOS/nixpkgs#326403

The OTP 27.0.1 changes are not building the documentation on Linux. The issue was reported here: https://github.com/NixOS/nixpkgs/pull/326403#issuecomment-2227047895. I wasn't able to reproduce this when building OTP separate from `nix-build -A erlang_27` so I'll need to dig a bit deeper to figure this out.

@happysalada @adamcstephens

---
GitHub: https://github.com/NixOS/nixpkgs/pull/327631
base-commit: b9b9e4f244a99d0d4b3df0a6b1c75fa4a196eeae
