From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/README.md: add guideline to link to nixos tests from packages
Date: Tue, 13 Aug 2024 18:24:34 +0000
Message-ID: <334450.patch.7951a375d006@nixpkgs.nixlore.dev>
In-Reply-To: <334450@nixpkgs.nixlore.dev>
References: <334450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334450/commits/7951a375d00687e44535eee18480474e81c6e85f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/README.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/README.md b/nixos/README.md
index 5f751e10e20a..2261803f4e7d 100644
--- a/nixos/README.md
+++ b/nixos/README.md
@@ -80,6 +80,7 @@ Reviewing process:
 
 - Ensure that all file paths [fit the guidelines](../CONTRIBUTING.md#file-naming-and-organisation).
 - Ensure that the module tests, if any, are succeeding.
+- Ensure that new module tests are added to the package `passthru.tests`.
 - Ensure that the introduced options are correct.
   - Type should be appropriate (string related types differs in their merging capabilities, `loaOf` and `string` types are deprecated).
   - Description, default and example should be provided.
@@ -95,7 +96,8 @@ Sample template for a new module review is provided below.
 ##### Reviewed points
 
 - [ ] module path fits the guidelines
-- [ ] module tests succeed on ARCHITECTURE
+- [ ] module tests, if any, succeed on ARCHITECTURE
+- [ ] module tests, if any, are added to package `passthru.tests`
 - [ ] options have appropriate types
 - [ ] options have default
 - [ ] options have example
