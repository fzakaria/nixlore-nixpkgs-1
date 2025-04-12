From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quassel: set mainProgram
Date: Sat, 12 Apr 2025 22:08:31 +0000
Message-ID: <398225.patch.62792578e3eb@nixpkgs.nixlore.dev>
In-Reply-To: <398225@nixpkgs.nixlore.dev>
References: <398225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398225/commits/62792578e3eba7f8501528f38ee0c35ce6e2a991
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/quassel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/irc/quassel/default.nix b/pkgs/applications/networking/irc/quassel/default.nix
index e87c9896370a..d85f22bf51cf 100644
--- a/pkgs/applications/networking/irc/quassel/default.nix
+++ b/pkgs/applications/networking/irc/quassel/default.nix
@@ -49,6 +49,8 @@ in
   pname = "quassel${tag}";
   version = "0.14.0";
 
+  mainProgram = "quassel";
+
   src = fetchFromGitHub {
     owner = "quassel";
     repo = "quassel";
