From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mlir: marked as broken but build succeeds
Date: Mon, 28 Apr 2025 09:07:42 +0000
Message-ID: <402482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402482
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in the title, the `mlir` package is marked as broken for versions >= 20, yet at least locally version `20.1.3` builds and the executable `mlir-opt` seems to function correctly. My understanding is that the package is marked broken as the library/header/tablegen files are not exported properly (I have 0 idea how cmake functions so apologies if this is incorrect), but this causes the executables to not be added to the nix cache.

The only reasoning for the package being marked broken that I could find was in this thread: https://github.com/NixOS/nixpkgs/pull/387155, which seems to reference a discussion that happened somewhere else. I also couldn't find any open (or closed) issue documenting this. Would it be possible to either:
- remove the broken flag
- somehow separately mark the dev output broken but not the executable output?
- document what the blocker/issue with this this package is?

cc @RossComputerGuy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402482
