From: "Laura" <202992428+Hitori-Laura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weather-fetch: init at 1.0.0
Date: Mon, 02 Jun 2025 12:26:35 +0000
Message-ID: <413215.patch.d6f8561b7aed@nixpkgs.nixlore.dev>
In-Reply-To: <413215@nixpkgs.nixlore.dev>
References: <413215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413215/commits/d6f8561b7aed88f0c08369460e9701236922885d
X-GitHub-Login: Hitori-Laura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/weather-fetch   | 1 +
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 2 insertions(+)
 create mode 160000 pkgs/tools/misc/weather-fetch

diff --git a/pkgs/tools/misc/weather-fetch b/pkgs/tools/misc/weather-fetch
new file mode 160000
index 000000000000..29ffb4b6cd3e
--- /dev/null
+++ b/pkgs/tools/misc/weather-fetch
@@ -0,0 +1 @@
+Subproject commit 29ffb4b6cd3e5aac032ca4768136c6a5c7d0fe6a
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57aefbbf9d1c..49ba3308f17d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16968,4 +16968,5 @@ with pkgs;
   davis = callPackage ../by-name/da/davis/package.nix {
     php = php83; # https://github.com/tchapi/davis/issues/195
   };
+  weather-fetch = callPackage ../tools/misc/weather-fetch { };
 }
