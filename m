From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] switch-to-configuration-ng: add a README
Date: Thu, 06 Jun 2024 03:26:56 +0000
Message-ID: <317623.patch.317c95620a59@nixpkgs.nixlore.dev>
In-Reply-To: <317623@nixpkgs.nixlore.dev>
References: <317623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317623/commits/317c95620a59bd2b53b508424a2f30e01da0343a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a README so nixpkgs folks can have a cursory understanding of what
this program is here for.
---
 pkgs/by-name/sw/switch-to-configuration-ng/README.md | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/sw/switch-to-configuration-ng/README.md

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/README.md b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
new file mode 100644
index 000000000000..7401a037dfcb
--- /dev/null
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/README.md
@@ -0,0 +1,3 @@
+# switch-to-configuration-ng
+
+This program is a reimplementation of [switch-to-configuration](nixos/modules/system/activation/switch-to-configuration.pl) in Rust. The goal is to be compatible in as many ways as possible to the original implementation, at least as long as the original is still in nixpkgs. Any behavioral modifications to this program should also be implemented in the original, and vice versa.
