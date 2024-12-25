From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wings: pin to erlang_25
Date: Wed, 25 Dec 2024 13:34:57 +0000
Message-ID: <368120.patch.f6f3fd53705d@nixpkgs.nixlore.dev>
In-Reply-To: <368120@nixpkgs.nixlore.dev>
References: <368120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368120/commits/f6f3fd53705d987e5057812d14dee20498d666b0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fa703f5370f..3bf064daba99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18764,4 +18764,8 @@ with pkgs;
   clash-verge-rev = callPackage ../by-name/cl/clash-verge-rev/package.nix {
     libsoup = libsoup_3;
   };
+
+  wings = callPackage ../by-name/wi/wings/package.nix {
+    erlang = erlang_25;
+  };
 }
