From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] dartHooks.dartInstallHook: Add trailing newline
Date: Thu, 18 Jan 2024 00:41:25 +0000
Message-ID: <281662.patch.e3b2edadef90@nixpkgs.nixlore.dev>
In-Reply-To: <281662@nixpkgs.nixlore.dev>
References: <281662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281662/commits/e3b2edadef90b55a6c4c9dcb486e5cc16bca0b87
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/hooks/dart-install-hook.sh      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
index fbaee6bc1d7a..349a0dfdef0e 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
@@ -40,4 +40,4 @@ fi
 
 if [ -z "${dontDartInstallCache-}" ]; then
     postInstallHooks+=(dartInstallCacheHook)
-fi
\ No newline at end of file
+fi
