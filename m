From: "alexlab2017" <alexlab2017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkmanager: correct example
Date: Tue, 12 Mar 2024 22:03:42 +0000
Message-ID: <295439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295439
X-GitHub-Login: alexlab2017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example pertinent to `fccUnlockScripts` contains wrong (maybe old) key names possibly leading to trial/error while configuring the option. This issue can be avoided updating the example.

No need to test it as just example test was changed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295439
base-commit: ddbd484a31481757a93d1ce7122dcb8469ff5fb2
