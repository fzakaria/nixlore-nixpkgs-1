From: "Sun YangKai" <sunk67188@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update ruff cli options
Date: Mon, 24 Mar 2025 15:16:10 +0000
Message-ID: <392733.patch.b8ca1cc786f5@nixpkgs.nixlore.dev>
In-Reply-To: <392733@nixpkgs.nixlore.dev>
References: <392733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392733/commits/b8ca1cc786f5a8e2c748cb530fd0e6e47d037b06
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/check-build-composefs-dump.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/check-build-composefs-dump.sh b/nixos/modules/system/etc/check-build-composefs-dump.sh
index da61651d1a5d..5ffc7585de5a 100755
--- a/nixos/modules/system/etc/check-build-composefs-dump.sh
+++ b/nixos/modules/system/etc/check-build-composefs-dump.sh
@@ -4,5 +4,5 @@
 file=$1
 
 black --check --diff $file
-ruff --line-length 88 $file
+ruff check $file
 mypy --strict $file
