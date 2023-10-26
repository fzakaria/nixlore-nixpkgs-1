From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.bind: add maintainer sarcasticadmin
Date: Thu, 26 Oct 2023 07:10:31 +0000
Message-ID: <263517.patch.12c82a1f641a@nixpkgs.nixlore.dev>
In-Reply-To: <263517@nixpkgs.nixlore.dev>
References: <263517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263517/commits/12c82a1f641ad182b70252113f0af5c74fa8430b
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bind.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index 01393398286e..a0868883b7b5 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -18,6 +18,10 @@ in
 {
   name = "bind";
 
+  meta = with lib.maintainers; {
+    maintainers = [ sarcasticadmin ];
+  };
+
   nodes.machine = { ... }: {
     services.bind.enable = true;
     services.bind.extraOptions = "empty-zones-enable no;";
