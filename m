From: "Valentin Chassignol" <valentin.chassignol@infomaniak.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.python-openstackclient Add neutron and octavia as CLI plugins
Date: Wed, 26 Jun 2024 07:40:02 +0000
Message-ID: <322593.patch.21d76a4ff3b0@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593/commits/21d76a4ff3b0bbb111a4d4f90a407ddf969470be
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-openstackclient/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 114b2aae444b..f78874f9124b 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -13,6 +13,7 @@
   python-ironicclient,
   python-keystoneclient,
   python-manilaclient,
+  python-neutronclient,
   python-openstackclient,
   requests-mock,
   requests,
@@ -73,6 +74,7 @@ buildPythonPackage rec {
         python-heatclient
         python-ironicclient
         python-manilaclient
+        python-neutronclient
       ];
     };
     tests.version = testers.testVersion {
