From: "Taeer Bar-Yam" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] typo
Date: Tue, 16 Jan 2024 14:24:51 +0000
Message-ID: <281331.patch.050ccd60efea@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/050ccd60efea6c207c267b95ff2c590e10de24a8
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/lib/test-driver/test_driver/driver.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 5f54047d08db..130d9b233ddd 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -231,7 +231,7 @@ class Driver:
                                 machine.start_command = start_cmd
                 else:
                     self.logger.error(
-                        f"Skipping the update of {start_cmd.machine_name}, because there are mltiple machines with that name. This shouldn't be possible, and is an error in the testing framework."
+                        f"Skipping the update of {start_cmd.machine_name}, because there are multiple machines with that name. This shouldn't be possible, and is an error in the testing framework."
                     )
 
         with self.logger.nested("updating vlans"):
