From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _9base: mark broken for x86_64-darwin
Date: Sun, 21 Jan 2024 16:48:41 +0000
Message-ID: <282643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282643
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_9base: mark broken for x86_64-darwin

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282641

error: call to undeclared function 'p9mbtowc'

Log: https://hydra.nixos.org/build/246581677/nixlog/1

~~CC @jk~~

(A fix is available in PR 282669)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282643
base-commit: 4b727cdbfacbc4a125d74cf83fd574291a9ba8ff
