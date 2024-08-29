From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Normalize mautrix services
Date: Thu, 29 Aug 2024 19:09:24 +0000
Message-ID: <338249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338249
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
All the mautrix services are not the same.
Particularly, mautrix-signal has the parameter : registerToSynapse and mautrix-whatsapp not
mautrix-signal use the variable MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET (https://github.com/NixOS/nixpkgs/blob/a0d6390cb3e82062a35d0288979c45756e481f60/nixos/modules/services/matrix/mautrix-signal.nix#L204)
while mautrix-whatsapp don't

### Expected behavior
It would be beautiful if all the services could have the same parameter because they are very similar in their config when not using nix.

### Notify maintainers

@niklaskorz
@frederictobiasc


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338249
