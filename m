From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.instructor: disable a benchmarking test
Date: Mon, 12 May 2025 19:41:03 +0000
Message-ID: <406550.patch.2c16db3f04a9@nixpkgs.nixlore.dev>
In-Reply-To: <406550@nixpkgs.nixlore.dev>
References: <406550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406550/commits/2c16db3f04a913a4ab1206a6b9ee4dd8cc272d8c
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/instructor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index da9f07b52970..97c1d863d189 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -88,6 +88,7 @@ buildPythonPackage rec {
     "test_raw_base64_autodetect_png"
 
     # Performance benchmarks that sometimes fail when running many parallel builds
+    "test_combine_system_messages_benchmark"
     "test_extract_system_messages_benchmark"
   ];
 
