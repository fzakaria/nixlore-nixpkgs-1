From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscod{e,ium}: add url handler startupWMClass
Date: Thu, 10 Oct 2024 08:11:24 +0000
Message-ID: <347688.patch.6db0bd2fa8ae@nixpkgs.nixlore.dev>
In-Reply-To: <347688@nixpkgs.nixlore.dev>
References: <347688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347688/commits/6db0bd2fa8ae3991e548e2596ec130c17f5009f2
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 6351b9d71bf1..352c25fe1720 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -149,6 +149,7 @@ in
       exec = executableName + " --open-url %U";
       icon = "vs${executableName}";
       startupNotify = true;
+      startupWMClass = shortName;
       categories = [ "Utility" "TextEditor" "Development" "IDE" ];
       mimeTypes = [ "x-scheme-handler/vs${executableName}" ];
       keywords = [ "vscode" ];
