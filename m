From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] [pdns-recursor YAML] release note
Date: Wed, 29 Jan 2025 19:59:08 +0000
Message-ID: <377801.patch.267c34af7b04@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/267c34af7b04819e357cabfb7bdefcc45e48cce0
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index a68525a93583..97d8188501a5 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -458,7 +458,7 @@
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
 
-- `services.pdns-recursor` [PowerDNS Recursor New Style (YAML) Settings] (https://docs.powerdns.com/recursor/yamlsettings.html)
+- `services.pdns-recursor` [PowerDNS Recursor New Style (YAML) Settings](https://docs.powerdns.com/recursor/yamlsettings.html)
   - pdns-recursor.settings has a similar format to the official YAML configuration.
   - The old options have been taken over, but in the YAML structure.
   - The configuration is entirely in pdns-recursor.settings and can be extended (YAML freeformType).
