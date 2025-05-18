From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] release-notes: mention removal of polipo module
Date: Sun, 18 May 2025 07:16:56 +0000
Message-ID: <408271.patch.27734eb99a98@nixpkgs.nixlore.dev>
In-Reply-To: <408271@nixpkgs.nixlore.dev>
References: <408271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408271/commits/27734eb99a988bcd9349cd3720ecec4f482b6f52
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index e3e7bce9160a..2eeaff371d16 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -16,7 +16,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- The `services.polipo` module has been removed as `polipo` is unmaintained and archived upstream.
 
 ## Other Notable Changes {#sec-release-25.11-notable-changes}
 
