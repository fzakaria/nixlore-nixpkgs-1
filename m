From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: update bundler version
Date: Fri, 15 Nov 2024 12:04:10 +0000
Message-ID: <356159.patch.dba59277c214@nixpkgs.nixlore.dev>
In-Reply-To: <356159@nixpkgs.nixlore.dev>
References: <356159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356159/commits/dba59277c214714bd05305d7e0f3beafb12c07c6
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix broken gitlab-sidekiq with bundler update
---
 .../applications/version-management/gitlab/rubyEnv/Gemfile.lock | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
index 034a7d66fe5c..15705711ef11 100644
--- a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
@@ -2310,4 +2310,4 @@ DEPENDENCIES
   yajl-ruby (~> 1.4.3)
 
 BUNDLED WITH
-   2.5.16
+   2.5.22
