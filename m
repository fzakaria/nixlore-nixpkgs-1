From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/opensnitch: increase logging level
Date: Sat, 31 May 2025 08:21:56 +0000
Message-ID: <412616.patch.65af72507c50@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616/commits/65af72507c50b8537968324e038aab3e706ac3f7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/opensnitch.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/opensnitch.nix b/nixos/tests/opensnitch.nix
index 3f279037df2e..46366b8ec5c1 100644
--- a/nixos/tests/opensnitch.nix
+++ b/nixos/tests/opensnitch.nix
@@ -34,6 +34,7 @@ in
             enable = true;
             settings.DefaultAction = "deny";
             settings.ProcMonitorMethod = m;
+            settings.LogLevel = 0;
           };
         }
       ) monitorMethods
@@ -46,6 +47,7 @@ in
             enable = true;
             settings.DefaultAction = "deny";
             settings.ProcMonitorMethod = m;
+            settings.LogLevel = 0;
             rules = {
               curl = {
                 name = "curl";
