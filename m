From: "hw-lunemann" <hw.lunemann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.22.1177 -> 0.22.1213
Date: Tue, 07 Jan 2025 22:05:09 +0000
Message-ID: <371933.patch.1414df0d8b83@nixpkgs.nixlore.dev>
In-Reply-To: <371933@nixpkgs.nixlore.dev>
References: <371933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371933/commits/1414df0d8b8374e4080dda95657abcf1ddf7e44a
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 8d5b2885b867..6dddd2f7a5d7 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.22.1177";
+  version = "0.22.1213";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha512-C4fwh47IDsJmmXPY9Rb7LKdXvFlEVQE8ycHu1s26A9ZBP69eVP+ai08ibCJDDk13DCQYk2BCO7cRtWq2PC1P8w==";
+    hash = "sha512-cXwc/QALl9rBpx/jZ8a5BUfhsNrDJeOtm5O+Zi4gNAvvEEQANJ4qX9JkYVNl9V6NKLlcyiZx9n2Nky3qtpHtEg==";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
