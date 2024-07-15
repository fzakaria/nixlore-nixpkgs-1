From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/networkd-notify/default.nix
Date: Mon, 15 Jul 2024 07:13:21 +0000
Message-ID: <327285.patch.5a210c86b869@nixpkgs.nixlore.dev>
In-Reply-To: <327285@nixpkgs.nixlore.dev>
References: <327285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327285/commits/5a210c86b8697ae33c38d59f91f6ecf4585e37bd
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkd-notify/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
index c3476dfa37dd..6671983e1e7d 100644
--- a/pkgs/tools/networking/networkd-notify/default.nix
+++ b/pkgs/tools/networking/networkd-notify/default.nix
@@ -24,6 +24,7 @@ buildPythonApplication rec {
   nativeBuildInputs = [
     wrapGAppsNoGuiHook
   ];
+
   propagatedBuildInputs = [
     dbus-python
     pygobject3
