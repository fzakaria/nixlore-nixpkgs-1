From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.filesystem: Don't test Nix-specific error messages
Date: Wed, 01 Nov 2023 18:02:25 +0000
Message-ID: <264860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264860
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
In https://github.com/NixOS/nix/pull/9269 the error messages change which would've broken this test. Ping @Ericson2314 @edolstra 

## Things done
- [x] Successfully ran the test with the Nix version from https://github.com/NixOS/nix/pull/9269

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264860
base-commit: 5fc25dedf3c29901e327025bf00e4105eb3875eb
