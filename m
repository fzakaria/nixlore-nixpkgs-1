From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] trgui-ng-web: init
Date: Sun, 18 May 2025 03:23:59 +0000
Message-ID: <408232.patch.ad582fc80727@nixpkgs.nixlore.dev>
In-Reply-To: <408232@nixpkgs.nixlore.dev>
References: <408232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408232/commits/ad582fc807271c92a1460dac14847e723a2a21ef
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trgui-ng-web/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/tr/trgui-ng-web/package.nix

diff --git a/pkgs/by-name/tr/trgui-ng-web/package.nix b/pkgs/by-name/tr/trgui-ng-web/package.nix
new file mode 100644
index 000000000000..bddf9e87a322
--- /dev/null
+++ b/pkgs/by-name/tr/trgui-ng-web/package.nix
@@ -0,0 +1 @@
+{ trgui-ng }: trgui-ng.passthru.frontend
