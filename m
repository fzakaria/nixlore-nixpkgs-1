From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] gitlab: 17.10.4 -> 17.11.1
Date: Thu, 24 Apr 2025 09:39:03 +0000
Message-ID: <401372.c2826989687@nixpkgs.nixlore.dev>
In-Reply-To: <401372@nixpkgs.nixlore.dev>
References: <401372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401372#issuecomment-2826989687
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending hunk was just
```diff
diff --cc pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
index 8b58c7e9f38c,2c630de53cd2..000000000000
--- a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
@@@ -2372,6 -2362,7 +2362,11 @@@ DEPENDENCIE
    webrick (~> 1.8.1)
    wikicloth (= 0.8.1)
    yajl-ruby (~> 1.4.3)
+   yard (~> 0.9)
  
  BUNDLED WITH
++<<<<<<< HEAD
 +   2.5.22
++=======
+    2.6.6
++>>>>>>> 91afa81d1526 (gitlab: 17.10.4 -> 17.11.1)
```
