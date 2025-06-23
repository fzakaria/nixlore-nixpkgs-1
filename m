From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharp-ls: 0.17.0 -> 0.18.0
Date: Mon, 23 Jun 2025 07:23:20 +0000
Message-ID: <419184.patch.1be40ea394f5@nixpkgs.nixlore.dev>
In-Reply-To: <419184@nixpkgs.nixlore.dev>
References: <419184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419184/commits/1be40ea394f5efba7774638a4df6f1ace50b251a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.17.0...0.18.0

Changelog:
https://github.com/razzmatazz/csharp-language-server/releases/tag/0.18.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index aed55650a4d2..4167fc1516e7 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -11,9 +11,9 @@ in
 
 buildDotnetGlobalTool rec {
   pname = "csharp-ls";
-  version = "0.17.0";
+  version = "0.18.0";
 
-  nugetHash = "sha256-8dPBDhLc+L/njlRE4UPqhWRV2k+jjgRri4rLW0dIHzM=";
+  nugetHash = "sha256-VSlyAt5c03Oiha21ZyQ4Xm/2iIse0h1eVrVpu+nWW3s=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
