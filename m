From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] forgot quotes in docs
Date: Tue, 16 Jan 2024 14:24:43 +0000
Message-ID: <281331.patch.8493c42f9db8@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/8493c42f9db864ed3b2cf6aae83cfe8aafb1f2c2
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/running-nixos-tests-interactively.section.md    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index c2bf38843a25..9c8a1dff407b 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -129,7 +129,7 @@ first launched. Then `rebuild()` can be called without arguments.
 ```ShellSession
 $ build_cmd="nix-build . -A nixosTests.login.driverInteractive"
 $ eval $build_cmd
-$ ./result/bin/nixos-test-driver --rebuild-cmd $build_cmd 2>machine_output
+$ ./result/bin/nixos-test-driver --rebuild-cmd "$build_cmd" 2>machine_output
 >>> start_all()
 [test edited in another window]
 >>> rebuild()
