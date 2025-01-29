From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] [pdns-recursor YAML] release note
Date: Wed, 29 Jan 2025 19:59:07 +0000
Message-ID: <377801.patch.18c8fd25df5e@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/18c8fd25df5e7787433ccadc7c727fc173b10547
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index b5f1491b3ad5..a68525a93583 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -458,7 +458,11 @@
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
 
-- `services.pdns-recursor` restructured to respect/generate the new YAML format (https://docs.powerdns.com/recursor/yamlsettings.html)
+- `services.pdns-recursor` [PowerDNS Recursor New Style (YAML) Settings] (https://docs.powerdns.com/recursor/yamlsettings.html)
+  - pdns-recursor.settings has a similar format to the official YAML configuration.
+  - The old options have been taken over, but in the YAML structure.
+  - The configuration is entirely in pdns-recursor.settings and can be extended (YAML freeformType).
+  - The parameters defined in the settings should be reviewed (referring to the official pdns-recursor documentation)
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
