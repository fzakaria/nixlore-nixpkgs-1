From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] OWNERS: add Darwin team
Date: Sun, 13 Oct 2024 02:22:50 +0000
Message-ID: <348183.patch.9ffc74c70181@nixpkgs.nixlore.dev>
In-Reply-To: <348183@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183/commits/9ffc74c7018109984eb985fd263e2bdccc1b8bc2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 3431762e9abb..895f436c7ef0 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -393,3 +393,8 @@ pkgs/by-name/lx/lxc*                    @adamcstephens
 /pkgs/by-name/in/installShellFiles/*     @Ericson2314
 /pkgs/test/install-shell-files/*         @Ericson2314
 /doc/hooks/installShellFiles.section.md  @Ericson2314
+
+# Darwin
+/pkgs/by-name/ap/apple-sdk                     @NixOS/darwin-core
+/pkgs/os-specific/darwin/apple-source-releases @NixOS/darwin-core
+/pkgs/stdenv/darwin                            @NixOS/darwin-core
