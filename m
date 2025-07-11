From: "Patrick Gehrsitz" <mryel00.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/pihole-ftl: add openFirewallDNS to docs example
Date: Fri, 11 Jul 2025 15:42:11 +0000
Message-ID: <424348.patch.9da74b34fe24@nixpkgs.nixlore.dev>
In-Reply-To: <424348@nixpkgs.nixlore.dev>
References: <424348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424348/commits/9da74b34fe245d23e986630efb7e532cfece7d87
X-GitHub-Login: mryel00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pihole-ftl.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
index 4a1b1f986708..0f79fd6101c4 100644
--- a/nixos/modules/services/networking/pihole-ftl.md
+++ b/nixos/modules/services/networking/pihole-ftl.md
@@ -22,6 +22,7 @@ Example configuration:
 {
   services.pihole-ftl = {
     enable = true;
+    openFirewallDNS = true;
     openFirewallDHCP = true;
     queryLogDeleter.enable = true;
     lists = [
