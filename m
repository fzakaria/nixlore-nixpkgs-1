From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] burpsuite: add yechielw to maintainers
Date: Sun, 11 May 2025 07:04:16 +0000
Message-ID: <406090.patch.d76b53333ede@nixpkgs.nixlore.dev>
In-Reply-To: <406090@nixpkgs.nixlore.dev>
References: <406090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406090/commits/d76b53333ede46f0e8cfa7fd1130f732ec4b9fd8
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 6d9dbaf03da9..599adc166ba8 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -111,6 +111,7 @@ buildFHSEnv {
       bennofs
       blackzeshi
       fab
+      yechielw
     ];
     mainProgram = "burpsuite";
   };
