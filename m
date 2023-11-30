From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jextract: 2023-04-14 -> 2023-11-27 (JDK 21)
Date: Thu, 30 Nov 2023 07:18:01 +0000
Message-ID: <271127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271127
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Upgrade to build with JDK 21 and use the ~~2023-09-25~~ 2023-11-27 commit from the `jdk21` branch of `jextract`. See Issue #270791.

## Things done

~~Nothing except the changes~~. I am new to Nix ~~and don't even know how to test this locally~~. Submitting ~~as a DRAFT PR~~ to attach to Issue #270791.

**Update:** I've installed and tested with a small `jextract`/`j.l.foreign` project on `darwin-aarch64` and it seems to be working.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271127
base-commit: 471ef7590dd8245a32fdcbf360c3a64e8f0e6f8e
