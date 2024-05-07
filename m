From: "trsteel88" <trsteel88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] platformsh: 4.17.0 -> 5.0.13
Date: Tue, 07 May 2024 00:49:32 +0000
Message-ID: <309681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309681
X-GitHub-Login: trsteel88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Remove the deprecated [legacy cli](https://github.com/platformsh/legacy-cli) in favor of the [new version](https://github.com/platformsh/cli).

## Things done

This script is a copy of the [Upsun CLI package](https://github.com/NixOS/nixpkgs/commit/6805bd7bb0f15118dd44ad7ece298153ef2392bd) which is released under the same repository.

I have modified the binary to use **platform** instead of **upsun**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309681
base-commit: d372356ff52a6700892638ea3df180b2317af015
