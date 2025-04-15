From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized: 0.30.1 -> 0.33.0
Date: Tue, 15 Apr 2025 16:30:39 +0000
Message-ID: <398908.patch.f164ee7bebbb@nixpkgs.nixlore.dev>
In-Reply-To: <398908@nixpkgs.nixlore.dev>
References: <398908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398908/commits/f164ee7bebbb9c537969a70d4036f41fd73ea5f5
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized/Gemfile | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ox/oxidized/Gemfile b/pkgs/by-name/ox/oxidized/Gemfile
index 7a7d3f0fb2ac..f26647965d5c 100644
--- a/pkgs/by-name/ox/oxidized/Gemfile
+++ b/pkgs/by-name/ox/oxidized/Gemfile
@@ -1,11 +1,5 @@
 source 'https://rubygems.org'
 
-gem 'oxidized', '0.30.1'
-gem 'oxidized-web', '0.14.0'
-
-# The version on rubygems is not up2date
-gem 'oxidized-script', git: 'https://github.com/ytti/oxidized-script.git', ref: '988cded5d89f52e274afb545bd3e011e19d5d22d'
-
-# Fix for https://github.com/ytti/oxidized/issues/2769
-gem 'psych', '~> 3.3.2'
-
+gem 'oxidized', '0.33.0'
+gem 'oxidized-web', '0.16.0'
+gem 'oxidized-script', '0.7.0'
