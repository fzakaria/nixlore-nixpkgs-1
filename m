From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] Update rl-2505.section.md
Date: Wed, 29 Jan 2025 19:59:13 +0000
Message-ID: <377801.patch.24206ef66d2a@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/24206ef66d2ac6a53e8d348f9914f3da50b24df8
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 8a4f3e38a3e3..ef21f9094051 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -555,6 +555,12 @@
 
 - `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option.
 
+- `services.pdns-recursor` [PowerDNS Recursor New Style (YAML) Settings](https://docs.powerdns.com/recursor/yamlsettings.html)
+  - pdns-recursor.settings has a similar format to the official YAML configuration.
+  - The old options have been taken over, but in the YAML structure.
+  - The configuration is entirely in pdns-recursor.settings and can be extended (YAML freeformType).
+  - The parameters defined in the settings should be reviewed (referring to the official pdns-recursor documentation)
+
 - The `stackclashprotection` hardening flag has been enabled by default on compilers that support it.
 
 - `services.rss-bridge` now has a `package` option as well as support for `caddy` as reverse proxy.
@@ -631,12 +637,6 @@
 
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
 
-- `services.pdns-recursor` [PowerDNS Recursor New Style (YAML) Settings](https://docs.powerdns.com/recursor/yamlsettings.html)
-  - pdns-recursor.settings has a similar format to the official YAML configuration.
-  - The old options have been taken over, but in the YAML structure.
-  - The configuration is entirely in pdns-recursor.settings and can be extended (YAML freeformType).
-  - The parameters defined in the settings should be reviewed (referring to the official pdns-recursor documentation)
-
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ```{=include=} sections
