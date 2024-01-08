From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/doc: Add release note for `pam.sshAgentAuth`
Date: Mon, 08 Jan 2024 17:26:57 +0000
Message-ID: <279641.patch.ccc0829a9565@nixpkgs.nixlore.dev>
In-Reply-To: <279641@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641/commits/ccc0829a9565bc3d2f3c91752aaa7a6e591d23b5
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 24d7531d3c9d..aa5331c8a3df 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -1107,6 +1107,10 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   includes options for the built-in rate limiter, bot protection and
   automatically configuring a local Redis server.
 
+ `security.pam.enableSSHAgentAuth` was renamed to `security.pam.sshAgentAuth.enable` and an `authorizedKeysFiles`
+  option was added, to control which `authorized_keys` files are trusted.  It defaults to the previous behaviour,
+  **which is insecure**: see [#31611](https://github.com/NixOS/nixpkgs/issues/31611).
+  
 - The iptables firewall module installs the `nixos-firewall-tool` now which
   allows the user to easily temporarily open ports through the firewall.
 
