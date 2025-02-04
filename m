From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: relax django-i18nfield constraint
Date: Tue, 04 Feb 2025 00:07:31 +0000
Message-ID: <379210.patch.df3383ca0a5d@nixpkgs.nixlore.dev>
In-Reply-To: <379210@nixpkgs.nixlore.dev>
References: <379210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379210/commits/df3383ca0a5db701de80edbc0e2f8e0b3a3b70e2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 28596726fba5..004c185e16ee 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -103,6 +103,7 @@ python.pkgs.buildPythonApplication rec {
     "django-csp"
     "django-filter"
     "django-hierarkey"
+    "django-i18nfield"
     "djangorestframework"
     "markdown"
     "pillow"
