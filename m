From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable LIBCLANG_BUILD_STATIC
Date: Sun, 02 Jun 2024 02:56:08 +0000
Message-ID: <316578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316578
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is required to get a single libclang.a library which is needed by rust bindgen with the static feature enabled. See https://github.com/KyleMayes/clang-rs/issues/171#issuecomment-2133983319

I might PR this however I'm not sure if this should be optional or not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316578
