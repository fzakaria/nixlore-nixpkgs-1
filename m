From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] omnisharp-roslyn: drop test for .NET 7
Date: Sun, 22 Sep 2024 10:02:09 +0000
Message-ID: <343690.patch.18542a7bff21@nixpkgs.nixlore.dev>
In-Reply-To: <343690@nixpkgs.nixlore.dev>
References: <343690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343690/commits/18542a7bff212cf15815530be088d3f86d5ee4a8
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnisharp-roslyn/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/om/omnisharp-roslyn/package.nix b/pkgs/by-name/om/omnisharp-roslyn/package.nix
index dd88a85a8284..5d3d57080011 100644
--- a/pkgs/by-name/om/omnisharp-roslyn/package.nix
+++ b/pkgs/by-name/om/omnisharp-roslyn/package.nix
@@ -97,7 +97,6 @@ let
       {
         # Make sure we can run OmniSharp with any supported SDK version, as well as without
         with-net6-sdk = with-sdk dotnetCorePackages.sdk_6_0;
-        with-net7-sdk = with-sdk dotnetCorePackages.sdk_7_0;
         with-net8-sdk = with-sdk dotnetCorePackages.sdk_8_0;
         no-sdk = with-sdk null;
       };
