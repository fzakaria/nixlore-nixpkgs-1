From: "Daylin Morgan" <daylinmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixlangserver: add homepage
Date: Mon, 12 Feb 2024 20:49:20 +0000
Message-ID: <288387.patch.74254d560878@nixpkgs.nixlore.dev>
In-Reply-To: <288387@nixpkgs.nixlore.dev>
References: <288387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288387/commits/74254d56087861ea174da2f81992296fdcac8ad7
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimlangserver/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nimlangserver/package.nix b/pkgs/by-name/ni/nimlangserver/package.nix
index 1544658889bc..634b6831330c 100644
--- a/pkgs/by-name/ni/nimlangserver/package.nix
+++ b/pkgs/by-name/ni/nimlangserver/package.nix
@@ -23,6 +23,7 @@ buildNimPackage (final: prev: {
     final.src.meta
     // {
       description = "The Nim language server implementation (based on nimsuggest)";
+      homepage = "https://github.com/nim-lang/langserver";
       license = licenses.mit;
       mainProgram = "nimlangserver";
       maintainers = with maintainers; [daylinmorgan];
