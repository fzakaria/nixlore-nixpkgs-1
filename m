From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: URL not present anymore
Date: Fri, 25 Oct 2024 10:04:35 +0000
Message-ID: <351131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351131
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, during a test, I found out that `nix --offline build nixpkgs#.legacyPackages.x86_64-darwin.hello` doesn't build anymore, because the url https://opensource.apple.com/source/developer_cmds/developer_cmds-63/mkdep/mkdep.sh doesn't seem to exist anymore.

As far as I can tell it's probably referenced from 
https://github.com/NixOS/nixpkgs/blob/86e1ad4ec007f4f0e9561886935fe9b278860de8/pkgs/development/tools/xcbuild/toolchains.nix#L16 - but I may be missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351131
