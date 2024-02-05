From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Name of executable not properly escaped in writer scripts
Date: Mon, 05 Feb 2024 01:44:15 +0000
Message-ID: <286403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286403
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just one example, there are more in this file.
https://github.com/NixOS/nixpkgs/blob/fdbcfd5c1a06119634e4bb4aeafab7c7127d6f80/pkgs/build-support/writers/scripts.nix#L75
At the very least I feel like this should be quoted, but `lib.escapeShellArg`ing it in a lot of places seems like the best solution to me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286403
