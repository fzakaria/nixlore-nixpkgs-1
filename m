From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlcl: change license to unfreeRedistributable
Date: Sun, 12 Nov 2023 01:18:20 +0000
Message-ID: <266942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266942
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLcL is actually unfreeRedistributable ([since 2021, it seems](https://blogs.oracle.com/database/post/sqlcl-now-under-the-oracle-free-use-terms-and-conditions-license)), under the https://www.oracle.com/downloads/licenses/oracle-free-license.html. Manually downloading the source is also not needed anymore.

Also switched to finalAttrs pattern instead of using rec.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266942
base-commit: 647a6f42eef18d2e8367f1870dfa718640b8a63a
