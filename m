From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fixup! nixos/doc: Add release note for `pam.sshAgentAuth`
Date: Mon, 08 Jan 2024 17:26:59 +0000
Message-ID: <279641.patch.2b6adf009c4b@nixpkgs.nixlore.dev>
In-Reply-To: <279641@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641/commits/2b6adf009c4bb4252c0dedbf5e92e96826eb800d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index aa5331c8a3df..d547a9bf8262 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -1110,7 +1110,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
  `security.pam.enableSSHAgentAuth` was renamed to `security.pam.sshAgentAuth.enable` and an `authorizedKeysFiles`
   option was added, to control which `authorized_keys` files are trusted.  It defaults to the previous behaviour,
   **which is insecure**: see [#31611](https://github.com/NixOS/nixpkgs/issues/31611).
-  
+
 - The iptables firewall module installs the `nixos-firewall-tool` now which
   allows the user to easily temporarily open ports through the firewall.
 
