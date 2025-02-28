From: "c4lliope" <c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [upgrade] `zoxide` -> 0.9.7
Date: Fri, 28 Feb 2025 01:55:14 +0000
Message-ID: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repairs an issue in code produced by `zoxide init nushell`.

* change version
* change sha256 hash
* see https://github.com/ajeetdsouza/zoxide/releases

ping @ysndr, @cole-h, @SuperSandro2000
I may need help changing `cargoHash`; mine seems broken locally because I used `zoxide.overrideAtrrs {....}`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385695
base-commit: 544ad16643c8264199bea93632f553ba1f522af0
