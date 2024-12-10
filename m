From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rockcraft: add tabulate to check inputs
Date: Tue, 10 Dec 2024 17:46:31 +0000
Message-ID: <363994.patch.e6c72076b497@nixpkgs.nixlore.dev>
In-Reply-To: <363994@nixpkgs.nixlore.dev>
References: <363994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363994/commits/e6c72076b497a6361b43876f17c121efe7fb86c9
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockcraft/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
index aff67bc26408..4b544879a611 100644
--- a/pkgs/by-name/ro/rockcraft/package.nix
+++ b/pkgs/by-name/ro/rockcraft/package.nix
@@ -42,6 +42,7 @@ python3Packages.buildPythonApplication rec {
       pytest-mock
       pytest-subprocess
       pytestCheckHook
+      tabulate
     ]
     ++ [ dpkg ];
 
