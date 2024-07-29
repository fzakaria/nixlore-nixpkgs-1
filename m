From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create vcpkg builder
Date: Mon, 29 Jul 2024 13:31:32 +0000
Message-ID: <330859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330859
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcpkg is a C++ package manager. We recently created a Nix package for it, but it can only be used in Nix shells and not for packages.

There were some discussions recently about creating a builder. Let's centralize the information here

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330859
