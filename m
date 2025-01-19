From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init-script-builder fix build
Date: Sun, 19 Jan 2025 21:36:02 +0000
Message-ID: <375160.patch.1ab18da1979c@nixpkgs.nixlore.dev>
In-Reply-To: <375160@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160/commits/1ab18da1979c015fd0cdabc42c071136b7248656
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: I244160844aad5fcfcab323dd721cfd87e4b8ddc0
---
 .../system/boot/loader/init-script/init-script-builder.sh      | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
index 60b9fe901db0..6c21dfaac09d 100644
--- a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
+++ b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
@@ -27,9 +27,6 @@ tmpOther="$targetOther.tmp"
 
 
 configurationCounter=0
-numAlienEntries=`cat <<EOF | egrep '^[[:space:]]*title' | wc -l
-@extraEntries@
-EOF`
 
 
 
