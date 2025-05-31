From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --specialisation nonexistent (wrong name( does not print any error message
Date: Sat, 31 May 2025 20:07:32 +0000
Message-ID: <412749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412749
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nixos-rebuild --specialisation` on a specialisation not declared in e.g. `configuration.nix`, such as

```sh
nixos-rebuild --specialisation my-nonexistent-specialisation
```

then you only get

```
building the system configuration...
Command exited with non-zero status 1
```

but no sensible error message.

It should best print e.g. `--specialisation my-nonexistent-specialisation: This specialisation does not exist`.

Tested on NixOS 25.05.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412749
