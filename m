From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-by-name: If channel no existent, fall back to nixos-unstable
Date: Wed, 22 Nov 2023 00:58:26 +0000
Message-ID: <269092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269092
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is needed for CI on the new 23.11 branches to succeed, since there's no corresponding channel yet

## Things done
- [x] Tested that it works: https://github.com/tweag/nixpkgs/pull/77

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269092
base-commit: 19cbff58383a4ae384dea4d1d0c823d72b49d614
