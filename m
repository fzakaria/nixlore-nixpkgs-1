From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocity: 3.4.0-unstable-2025-02-28 -> 3.4.0-unstable-2025-03-27
Date: Mon, 31 Mar 2025 12:05:38 +0000
Message-ID: <394898.patch.dc2422cb8918@nixpkgs.nixlore.dev>
In-Reply-To: <394898@nixpkgs.nixlore.dev>
References: <394898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394898/commits/dc2422cb8918e2aa0c1133dfea406d5f37e36f92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3db2db43cd0f1c9178bd27f2906242b051c560d5)
---
 pkgs/by-name/ve/velocity/deps.json   | 98 ++++++++++++++--------------
 pkgs/by-name/ve/velocity/package.nix |  6 +-
 2 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/deps.json b/pkgs/by-name/ve/velocity/deps.json
index ca1861bd45d5..b9206c222094 100644
--- a/pkgs/by-name/ve/velocity/deps.json
+++ b/pkgs/by-name/ve/velocity/deps.json
@@ -608,72 +608,72 @@
   "io/netty#netty-bom/4.1.104.Final": {
    "pom": "sha256-WmXgahWdINO0gAYkpXDGRtvucQsrU5s0SaJoVYwonpw="
   },
-  "io/netty#netty-buffer/4.1.114.Final": {
-   "jar": "sha256-Q26iVyXZLB9ZCoV9Rtwcj1xU1/J3WYTbJlXl47wNl8k=",
-   "pom": "sha256-s/B89Cce5aSkWeqKDZ9PFpEak1U1eDHQVxDvZPi4xc4="
+  "io/netty#netty-buffer/4.1.119.Final": {
+   "jar": "sha256-MiJiGNhUwuUdSTWn6+RmO3Lsua9NqIG4a/UY5hrtSNM=",
+   "pom": "sha256-ZxrAlb6wlY6qKsRVFJKWSVO3ZDD3VBbGa93g8++Qb0k="
   },
-  "io/netty#netty-codec-haproxy/4.1.114.Final": {
-   "jar": "sha256-qWIW00fHIZ9psvT4dDzgruasdQs2kXOXReu8wQ60lSg=",
-   "pom": "sha256-o5m+RgepdUnSSa128vz24JKvY9NE4ycu/UTfIXV8z+A="
+  "io/netty#netty-codec-haproxy/4.1.119.Final": {
+   "jar": "sha256-37y7TkXFgwaVU57Z6L3+EHQKorLM0Df3xsJXny5wq/4=",
+   "pom": "sha256-igsZt4CSwJwqUaAhzhIyeBTtF/L77u1WjeprreJlelo="
   },
-  "io/netty#netty-codec-http/4.1.114.Final": {
-   "jar": "sha256-VhUM6QD22TH843p/sF19dUeNbQuLVWoheBly65w+198=",
-   "pom": "sha256-6P6eu4YvHdXDpr6H6FGjs7KKfuxK+NcKy+ywwegW864="
+  "io/netty#netty-codec-http/4.1.119.Final": {
+   "jar": "sha256-/0jbY+ROJz5neDLlLMKhziZw2nlvIq8SmovUw3hqLTQ=",
+   "pom": "sha256-vOiQ0Qr5A4IpExJ+naVAK73GZuDCUEOKeMkcwS4nKNA="
   },
-  "io/netty#netty-codec/4.1.114.Final": {
-   "jar": "sha256-cdFFSRRWtTIS444keHu77Qx32FD3NS4k5TXSam7qkTs=",
-   "pom": "sha256-9VFgq+xGNjTDZFmRTMYMtZSJ3Lcj6H6acaw3vfNwa4Q="
+  "io/netty#netty-codec/4.1.119.Final": {
+   "jar": "sha256-xJeTSgV0RLEmqG4G8rUJGI5IymxaXhTBgqAvHoyNX9s=",
+   "pom": "sha256-ZJYD0FaxmxgvbbDAyUVlNHgLtLpXV8/lRAYsIiTBb44="
   },
-  "io/netty#netty-common/4.1.114.Final": {
-   "jar": "sha256-1rBTs7J8xWggfyVJAty2+V3SOMG51V73GdLE+OtHYiM=",
-   "pom": "sha256-PC59GBM6xtjk9ELMX6X+BJL1y/h4vw9xV8bUENpxn10="
+  "io/netty#netty-common/4.1.119.Final": {
+   "jar": "sha256-mRppsVlNytmSbiaOfpRTDP2qif7vQq8mkiowLT4ukhI=",
+   "pom": "sha256-PMa/2IxM0XguEknOg8O1TyruD8YVy32HoFU3i66XUyM="
   },
-  "io/netty#netty-handler/4.1.114.Final": {
-   "jar": "sha256-V74l7GyPpwUv6QEZNz2LyXnNN/oAcKE1wOafX44N2tA=",
-   "pom": "sha256-aU/m+43+kUiiMm539WFB/Ou8zCy4sp8oV3Z5YWTsapM="
+  "io/netty#netty-handler/4.1.119.Final": {
+   "jar": "sha256-m0m+mONrt5ogJf+1FZrsh9onIM+lRfVt45w7wQhYexs=",
+   "pom": "sha256-thDmZTNdjjhqUojfU4o1bv+tZCNR4ZoVgzXqDSoASUs="
   },
-  "io/netty#netty-parent/4.1.114.Final": {
-   "pom": "sha256-ocilU65+Q78O2YbSLwN53PDC+3/Dlx3GBX7VydBMWmg="
+  "io/netty#netty-parent/4.1.119.Final": {
+   "pom": "sha256-/zqMSVFYZZvdITF/YSVIv1jXFNswT87Gm4BJake2hgM="
   },
-  "io/netty#netty-resolver/4.1.114.Final": {
-   "jar": "sha256-GWYefx297pf+maIn++0GltKcPN8/jy2YOaeQaVwr8Kw=",
-   "pom": "sha256-hoQ5BUAfZgXVdfSFi1jB6tzx48C8zUF3h8sK0GIcwSA="
+  "io/netty#netty-resolver/4.1.119.Final": {
+   "jar": "sha256-O2yfn282B0chPRVJcd7B/IhSgg3BqY0FX/CdCWdviDY=",
+   "pom": "sha256-NmDAaSSYZKymorltz1va46qqJv8G7zHGgy8fRbPcfXc="
   },
-  "io/netty#netty-transport-classes-epoll/4.1.114.Final": {
-   "jar": "sha256-qQtCd99Wi+BWLggnEGCiiHDFe6WpH+eSBX8R6Yb+d34=",
-   "pom": "sha256-Zsd1AZ1ns6QKaIAmW5DciLAWYMU9t64vZc/qXnSZRxU="
+  "io/netty#netty-transport-classes-epoll/4.1.119.Final": {
+   "jar": "sha256-OO28600PPByHvI25+BLTFzQsnI6VpKBS+3lqL3itCY4=",
+   "pom": "sha256-b+EBjyF42dyvIbm0LVNPHT/2eLUS7Km+wORqr9KEGdU="
   },
-  "io/netty#netty-transport-classes-kqueue/4.1.114.Final": {
-   "jar": "sha256-igf+1ZhVAt1ok29wsN1WOdLmnCV8IwBhCTbODm2phH0=",
-   "pom": "sha256-kMv2b+fCoYWq8twosBNvjvi6jrUb4cMZvL1/c3KvCfU="
+  "io/netty#netty-transport-classes-kqueue/4.1.119.Final": {
+   "jar": "sha256-r4T3GgvN6eTKLY8ct79qbU0kmSOnms4UqG/qgYqPkPc=",
+   "pom": "sha256-UD3mbIm3UTYOnfZkk8ME617x8T3IdwhZZrHV4mqnMHw="
   },
-  "io/netty#netty-transport-native-epoll/4.1.114.Final": {
-   "jar": "sha256-2JkbiwluoPBNh/463pSAS79rzh5gGfiGt/cVBHQbqW8=",
-   "pom": "sha256-ktTe6GXcAC/vZOGeYCtvZhZmfaIlaIafsRNXFaA0S/g="
+  "io/netty#netty-transport-native-epoll/4.1.119.Final": {
+   "jar": "sha256-lgYKW1oKODfqQmHpfPpCi9HXZFqIMsGFievNhokLXRg=",
+   "pom": "sha256-irxRuVvO8pFNK/HU9PpWny7DWG3qRT5wjJw0HtVe4ek="
   },
-  "io/netty#netty-transport-native-epoll/4.1.114.Final/linux-aarch_64": {
-   "jar": "sha256-+6GSmRoRefTwTILWmkOwYTYhbqxZdPijCIGIcFj6Zq0="
+  "io/netty#netty-transport-native-epoll/4.1.119.Final/linux-aarch_64": {
+   "jar": "sha256-IlrvlWIYlmLgPJK9Xls+uFGlSZ2H75ArJky5JJiLGH0="
   },
-  "io/netty#netty-transport-native-epoll/4.1.114.Final/linux-x86_64": {
-   "jar": "sha256-eYcT5BNd6bq35L0DqHsG6XLojUz0oflRu7Kj6jnMyjg="
+  "io/netty#netty-transport-native-epoll/4.1.119.Final/linux-x86_64": {
+   "jar": "sha256-ElV5I6UGnnNqkwXHOoezA7qeibMto+yV3qaoVvP9Y5c="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.114.Final": {
-   "jar": "sha256-ZDsb2bP3TupUEfQodb3GT7grOpQT1mzqKuRmIAc/V4A=",
-   "pom": "sha256-DKdmrzuwjfpEdHx8rGe0CNW2zB/tBR/rwbQj7cB3r7c="
+  "io/netty#netty-transport-native-kqueue/4.1.119.Final": {
+   "jar": "sha256-F0Q4piU+ddPbVQ69CGJxq5bBHU5+jaPWpyr5xrSjhac=",
+   "pom": "sha256-sRoWwXL4F9pvCSo64FJjKP7oNU7GH9kdmQsEqsaPlA4="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.114.Final/osx-aarch_64": {
-   "jar": "sha256-aLbd/ls3tAJMJUNGChZcA0qRzDIVMk1OR6EwjqPrQEY="
+  "io/netty#netty-transport-native-kqueue/4.1.119.Final/osx-aarch_64": {
+   "jar": "sha256-UtgGg6dkTO9ClKcZ0oXNaJeagkMZCB4kDRScsuZcx1E="
   },
-  "io/netty#netty-transport-native-kqueue/4.1.114.Final/osx-x86_64": {
-   "jar": "sha256-Wjj8Tr8ZkHfEkl+lJTzm73ibqlQhCgNQkZAvBgckWhk="
+  "io/netty#netty-transport-native-kqueue/4.1.119.Final/osx-x86_64": {
+   "jar": "sha256-vDl3sM1Wo99hxhF6jfQd/Trv7oYuPFHKDUo4wzP/SqA="
   },
-  "io/netty#netty-transport-native-unix-common/4.1.114.Final": {
-   "jar": "sha256-/WTAfJ4Gj4DcJx9idyeCRjKKFxvmaavf4LyLIibZgN4=",
-   "pom": "sha256-gytDwoTiwM8PV9YpKPpylntqpuXch2bGybLQH933lR0="
+  "io/netty#netty-transport-native-unix-common/4.1.119.Final": {
+   "jar": "sha256-iuVhj2kybm0Xt3sBQPnSdxGNvSOQbKB2OLwBNlcoxlA=",
+   "pom": "sha256-SqiNTykFV76vUGtoXKVeZH7LM0d2IYCID+Qiypddgko="
   },
-  "io/netty#netty-transport/4.1.114.Final": {
-   "jar": "sha256-KoYJ/mqLTJ1ZZca5AXd7S9CyZgBkfuKqfU2T9NXHgN4=",
-   "pom": "sha256-lFGxCRev0ijFiSVB2UrMPWgUyNc1icQFDHeakh+rnII="
+  "io/netty#netty-transport/4.1.119.Final": {
+   "jar": "sha256-wJIeoOecO5Ntqr4Iom6SZkKkrSSVHWEV+0M2LCHf6xA=",
+   "pom": "sha256-emUG02VfdKWneuAMaq/ZB70qt+0gAMNesqiObuTdA70="
   },
   "it/unimi/dsi#fastutil/8.5.15": {
    "jar": "sha256-z/62ZzvfHm5Dd9aE3y9VrDWc9c9t9hPgXmLe7qUAk2o=",
diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 5cf39a780a19..15b0c13e0593 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.4.0-unstable-2025-02-28";
+  version = "3.4.0-unstable-2025-03-27";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "b8fe3577c9582972a92134642e35eb7fac671376";
-    hash = "sha256-V+h2+M567niYmDWxT6hInbsVivL3pLp2pZO8D91kXkg=";
+    rev = "d2cd79185b56bab1adbd45acb1caf0ea7f24d84e";
+    hash = "sha256-WnXDBofr2zkkNvuFYG/6AijgzuDR/8CISafmGDXazgc=";
   };
 
   nativeBuildInputs =
