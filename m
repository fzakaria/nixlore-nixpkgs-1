From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] apache-airflow: add taranarmo to maintainers
Date: Sun, 06 Apr 2025 12:10:09 +0000
Message-ID: <396544.patch.d3fbf4a5097f@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544/commits/d3fbf4a5097feb7b94eda1775aeb6a64cba4d9a2
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index a8a8fd9ecaac..4423b17bc54f 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -340,6 +340,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       gbpdt
       ingenieroariel
+      taranarmo
     ];
     knownVulnerabilities = [
       "CVE-2023-50943"
