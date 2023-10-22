From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xrdp: fix "Can't open config file /etc/xrdp/sesman.ini"
Date: Sun, 22 Oct 2023 15:52:26 +0000
Message-ID: <262768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262768
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"/etc/xrdp/sesman.ini" was hardcoded in xrdp-charsrv

@chvp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262768
base-commit: b2426befa0083bbb1b835edba2165cb2c39ce8ce
