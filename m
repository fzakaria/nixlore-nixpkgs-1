From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing spell check of corresponding user locale by default
Date: Sat, 18 May 2024 05:17:51 +0000
Message-ID: <312595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312595
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem

Currently users will find that spell checking is broken on a lot of apps, but if they don't know how the spell checking ecosystem works on Linux, they may not be able to find a solution quickly.

See https://github.com/NixOS/nixpkgs/issues/295026, and I've explained a bit how spell checking works currently in it.

# Proposed solution

1. Let the locale (such as `en_US`) and the packages in the spell checking package sets form a one-to-one correspondence as much as possible.
2. Add a nixos module to install spell checking packages according to `i18n.supportedLocales`, probably in `i18n`, which should be enabled by default in desktop environments.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312595
