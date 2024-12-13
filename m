From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] btcpayserver: 1.13.5 -> 1.13.7
Date: Fri, 13 Dec 2024 21:48:29 +0000
Message-ID: <365031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365031
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] The [nix-bitcoin VM test](https://gist.github.com/erikarvstedt/74cfaeb25621215aaa3de144e36409e2) succeeds on `x86_64-linux`.

This PR also fixes the btcpayserver update script that was broken after nbxplorer was moved to `pkgs/by-name`.
btcpayserver has now also been moved to `pkgs/by-name`.

Notes for reviewers:
You can verify GPG signatures with `refetch=1 pkgs/by-name/bt/btcpayserver/update.sh`.

cc @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365031
base-commit: 042e91d55009ce321eb40ead276e93c5f60093e1
