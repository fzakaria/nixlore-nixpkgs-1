From: "RaySlash" <stevemathewjoy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hid-tmff2: 0.81 -> 0.82
Date: Sat, 16 Nov 2024 05:53:28 +0000
Message-ID: <356375.patch.3e7fb9550277@nixpkgs.nixlore.dev>
In-Reply-To: <356375@nixpkgs.nixlore.dev>
References: <356375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356375/commits/3e7fb9550277f97b4113e10718da2078b39baeed
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-tmff2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
index bc296e9ab622..7957bf90400a 100644
--- a/pkgs/os-specific/linux/hid-tmff2/default.nix
+++ b/pkgs/os-specific/linux/hid-tmff2/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation {
   pname = "hid-tmff2";
   # https://github.com/Kimplul/hid-tmff2/blob/ca168637fbfb085ebc9ade0c47fa0653dac5d25b/dkms/dkms-install.sh#L12
-  version = "0.81";
+  version = "0.82";
 
   src = fetchFromGitHub {
     owner = "Kimplul";
     repo = "hid-tmff2";
-    rev = "ca168637fbfb085ebc9ade0c47fa0653dac5d25b";
-    hash = "sha256-Nm5m5xjwJGy+ia4nTkvPZynIxUj6MVGGbSNmIcIpziM=";
+    rev = "343c01bcddf5368ef5465c9848c37bbe6ffc950d";
+    hash = "sha256-ojul5Er6z+cd5dj6J/yAUaGtX6g2Z2eBNCsnOKmqHck=";
     # For hid-tminit. Source: https://github.com/scarburato/hid-tminit
     fetchSubmodules = true;
   };
