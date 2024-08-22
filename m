From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] floorp: align build options with upstream
Date: Thu, 22 Aug 2024 13:35:23 +0000
Message-ID: <336543.patch.583b0b0c1c55@nixpkgs.nixlore.dev>
In-Reply-To: <336543@nixpkgs.nixlore.dev>
References: <336543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336543/commits/583b0b0c1c5563a58166c43bf26f683e324bfa09
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit ef1ca38de096adf76e5d9379eed0f9249b33207b)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 00021c5fdb34..be20ac36b50c 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -30,6 +30,7 @@
     "--with-app-name=${pname}"
     "--with-app-basename=${applicationName}"
     "--with-unsigned-addon-scopes=app,system"
+    "--enable-proxy-bypass-protection"
   ];
 
   extraPostPatch = ''
