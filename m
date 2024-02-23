From: "Michael Schneider" <michi@aegidien.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testDriver: remove pinned mypy python version
Date: Fri, 23 Feb 2024 02:34:35 +0000
Message-ID: <290747.patch.fe4edb712c90@nixpkgs.nixlore.dev>
In-Reply-To: <290747@nixpkgs.nixlore.dev>
References: <290747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290747/commits/fe4edb712c90667ffa199f0ee3cb670d75c83b91
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/pyproject.toml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/lib/test-driver/pyproject.toml b/nixos/lib/test-driver/pyproject.toml
index 8638f14dfdae..17b7130a4bad 100644
--- a/nixos/lib/test-driver/pyproject.toml
+++ b/nixos/lib/test-driver/pyproject.toml
@@ -37,7 +37,6 @@ target-version = ['py39']
 include = '\.pyi?$'
 
 [tool.mypy]
-python_version = "3.10"
 warn_redundant_casts = true
 disallow_untyped_calls = true
 disallow_untyped_defs = true
