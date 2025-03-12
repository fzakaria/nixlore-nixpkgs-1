From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/release-notes: mention new startx options
Date: Wed, 12 Mar 2025 13:02:34 +0000
Message-ID: <389213.patch.c8d0a944f594@nixpkgs.nixlore.dev>
In-Reply-To: <389213@nixpkgs.nixlore.dev>
References: <389213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389213/commits/c8d0a944f594d0b57726ad0b0b497f9a5f341d24
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 87bf2c1b1cca..1dfdb3260f51 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -548,6 +548,8 @@
 
 - `services.avahi.ipv6` now defaults to true.
 
+- In the `services.xserver.displayManager.startx` module, two new options [generateScript](#opt-services.xserver.displayManager.startx.generateScript) and [extraCommands](#opt-services.xserver.displayManager.startx.extraCommands) have been added to to declaratively configure the .xinitrc script.
+
 - All services that require a root certificate bundle now use the value of a new read-only option, `security.pki.caBundle`.
 
 - hddfancontrol has been updated to major release 2. See the [migration guide](https://github.com/desbma/hddfancontrol/tree/master?tab=readme-ov-file#migrating-from-v1x), as there are breaking changes.
