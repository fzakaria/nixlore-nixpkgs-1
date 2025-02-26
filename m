From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Comment obsolete packages
Date: Wed, 26 Feb 2025 20:50:22 +0000
Message-ID: <385380.patch.7832d4809e53@nixpkgs.nixlore.dev>
In-Reply-To: <385380@nixpkgs.nixlore.dev>
References: <385380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385380/commits/7832d4809e53701d7985f962889679b6c29bbc2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-aiobotocore/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-aiobotocore/update.sh b/pkgs/development/python-modules/types-aiobotocore/update.sh
index 04eb9ad61934..b9dd1c209a9e 100755
--- a/pkgs/development/python-modules/types-aiobotocore/update.sh
+++ b/pkgs/development/python-modules/types-aiobotocore/update.sh
@@ -163,8 +163,8 @@ packages=(
   types-aiobotocore-iot-data
   types-aiobotocore-iot-jobs-data
   # types-aiobotocore-iot-roborunner  Obsolete, will be removed soon
-  types-aiobotocore-iot1click-devices
-  types-aiobotocore-iot1click-projects
+  # types-aiobotocore-iot1click-devices
+  # types-aiobotocore-iot1click-projects
   types-aiobotocore-iotanalytics
   types-aiobotocore-iotdeviceadvisor
   types-aiobotocore-iotevents
@@ -355,7 +355,7 @@ packages=(
   types-aiobotocore-wellarchitected
   types-aiobotocore-wisdom
   types-aiobotocore-workdocs
-  types-aiobotocore-worklink
+  # types-aiobotocore-worklink
   types-aiobotocore-workmail
   types-aiobotocore-workmailmessageflow
   types-aiobotocore-workspaces
