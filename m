From: "joscha" <joscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deno: make update script independent from CWD
Date: Wed, 31 Jul 2024 15:32:49 +0000
Message-ID: <331324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331324
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the deno update script to be independent of where it is executed.

references https://github.com/msteen/nix-prefetch/issues/53

---
GitHub: https://github.com/NixOS/nixpkgs/pull/331324
base-commit: 9a85a8f52df52463a720070fd80877f5cb58b0c7
