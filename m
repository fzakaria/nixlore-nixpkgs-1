From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/soju: use message-store instead of deprecated log in config
Date: Sat, 31 Aug 2024 16:07:10 +0000
Message-ID: <338650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338650
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From message-store section in https://soju.im/doc/soju.1.html :

"(log is a deprecated alias for this directive.)"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338650
base-commit: 487972dea26df915acecc047c738295f316de640
