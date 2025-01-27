From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs assertions' message can be pretty useless sometimes.
Date: Mon, 27 Jan 2025 10:10:45 +0000
Message-ID: <377268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377268
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You suddenly bump into a `"Failed Assertion"` on NixOS, you see as much info as `"kernel module and userspace versions are not matching"`. You follow the instructions and run `rebuild` again with `--show-trace`.

- What do you expect to see: The module with the failed assertion;

- What do you get: `attrsets.nix`, `attrsets.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `modules.nix`, `top-level.nix`. Pretty useless.

- Workaround: User clones nixpkgs and ripgrep the message.

- Suggestion: First allow, and later enforce, module maintainers to add “module namespace” and even “details” to the assertion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377268
