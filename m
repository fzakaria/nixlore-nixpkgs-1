From: "bravely-beep" <bravely-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: option to allow passwords to remain mutable while `users.mutableUsers = false`
Date: Mon, 14 Apr 2025 11:58:30 +0000
Message-ID: <398553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398553
X-GitHub-Login: bravely-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to be able to define all details of my system's users declaratively in `configuration.nix`, **except** secrets such as user passwords. I would like to allow users to change their own password imperatively, and have the changed password apply without requiring a system rebuild.

I propose a new option named `users.mutablePasswords` or `users.mutableSecrets`, which if set to `true` will allow users to set their own password imperatively using `passwd`, while still applying all of the non-password-related effects of `users.mutableUsers = false`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398553
