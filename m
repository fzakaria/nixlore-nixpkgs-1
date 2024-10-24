From: "mbrunnen" <mbrunnen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compile toolchain test is deactivated, but not broken (anymore)
Date: Thu, 24 Oct 2024 20:46:29 +0000
Message-ID: <351021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351021
X-GitHub-Login: mbrunnen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test `tests.cc-multilib-gcc.x86_64-linux` is working:

https://hydra.nixos.org/job/nixpkgs/staging-next/tests.cc-multilib-gcc.x86_64-linux,

but deactivated:

https://github.com/NixOS/nixpkgs/blob/ca63cb8a24589518bdcb45f3689e50f4bc629271/pkgs/top-level/release.nix#L179C1-L179C54

Sorry, first issue

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351021
