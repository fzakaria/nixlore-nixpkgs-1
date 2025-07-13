From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] intel-oneapi-hpckit: init at 2025.2.0.575
Date: Sun, 13 Jul 2025 19:39:25 +0000
Message-ID: <424900.patch.ea60febd6608@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900/commits/ea60febd6608a0529670f8818da4f1fc82061a05
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi-hpckit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-oneapi-hpckit/package.nix

diff --git a/pkgs/by-name/in/intel-oneapi-hpckit/package.nix b/pkgs/by-name/in/intel-oneapi-hpckit/package.nix
new file mode 100644
index 000000000000..71599c0f677d
--- /dev/null
+++ b/pkgs/by-name/in/intel-oneapi-hpckit/package.nix
@@ -0,0 +1,7 @@
+{ intel-oneapi-basekit }:
+intel-oneapi-basekit.makeKit {
+  kit = "hpc";
+  version = "2025.2.0.575";
+  uuid = "e974de81-57b7-4ac1-b039-0512f8df974e";
+  sha256 = "sha256-xu00FBbRgyVE7kWOI29Kt2l58ZTs7E90vYMTV9d7LX4=";
+}
