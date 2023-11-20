From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make Brave policy configuration separable from Chromium policy configuration
Date: Mon, 20 Nov 2023 23:32:40 +0000
Message-ID: <268834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268834
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the temptation to unify them, but there are several reasons why a user would want them to be separated:

1) Brave has a built-in adblocker. Chromium & Google Chrome do not. So it doesn't make sense to copy the same set of extensions to all of them.
2) Setting incompatibility / inapplicability may vary from fork to fork.
3) Tailoring extensions to specific per-browser use cases enables more flexibility of system configuration

Last touch on [chromium policy config](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/chromium.nix): @pennae

Not sure if the Brave / Chromium package maintainers should be contacted too, but I'm erring against as policy management can be handled separately from packaging, given the clear state/logic isolation on these applications.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268834
