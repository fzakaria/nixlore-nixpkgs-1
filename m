From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI should enforce that reverts have a description.
Date: Mon, 06 Nov 2023 16:41:30 +0000
Message-ID: <265877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265877
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often we see revert commits committed that don't include a description of the reason for the revert.  It would be good to enforce that.  Probably would just need to be running a regex over the commit message.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265877
