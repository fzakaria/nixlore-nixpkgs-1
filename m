From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] curl: fix line endings in patched test 2005
Date: Thu, 23 Jan 2025 13:30:57 +0000
Message-ID: <376126.patch.7d06938916cc@nixpkgs.nixlore.dev>
In-Reply-To: <376126@nixpkgs.nixlore.dev>
References: <376126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376126/commits/7d06938916ccf9c0db09a7733746efed2c3328bb
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../curlMinimal/fix-password-only-netrc.patch  | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cu/curlMinimal/fix-password-only-netrc.patch b/pkgs/by-name/cu/curlMinimal/fix-password-only-netrc.patch
index fced57221dc9..c0a442cc8f69 100644
--- a/pkgs/by-name/cu/curlMinimal/fix-password-only-netrc.patch
+++ b/pkgs/by-name/cu/curlMinimal/fix-password-only-netrc.patch
@@ -23,7 +23,7 @@ Closes #15768
  create mode 100644 tests/data/test2005
 
 diff --git a/lib/netrc.c b/lib/netrc.c
-index cbc86484f6f..b517c1dfab6 100644
+index cbc86484f6f8..b517c1dfab67 100644
 --- a/lib/netrc.c
 +++ b/lib/netrc.c
 @@ -267,7 +267,8 @@ static int parsenetrc(struct store_netrc *store,
@@ -48,7 +48,7 @@ index cbc86484f6f..b517c1dfab6 100644
            keyword = NONE;
            found = 0;
 diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
-index bd9a0bbaaff..105108309d5 100644
+index bd9a0bbaaff1..105108309d52 100644
 --- a/tests/data/Makefile.am
 +++ b/tests/data/Makefile.am
 @@ -238,7 +238,7 @@ test1941 test1942 test1943 test1944 test1945 test1946 test1947 test1948 \
@@ -62,7 +62,7 @@ index bd9a0bbaaff..105108309d5 100644
  test2024 test2025 test2026 test2027 test2028 test2029 test2030 test2031 \
 diff --git a/tests/data/test2005 b/tests/data/test2005
 new file mode 100644
-index 00000000000..91e256298a4
+index 000000000000..91e256298a40
 --- /dev/null
 +++ b/tests/data/test2005
 @@ -0,0 +1,55 @@
@@ -112,12 +112,12 @@ index 00000000000..91e256298a4
 +# Verify data after the test has been "shot"
 +<verify>
 +<protocol>
-+GET / HTTP/1.1
-+Host: %HOSTIP:%HTTPPORT
-+Authorization: Basic %b64[:5up3r53cr37]b64%
-+User-Agent: curl/%VERSION
-+Accept: */*
-+
++GET / HTTP/1.1
++Host: %HOSTIP:%HTTPPORT
++Authorization: Basic %b64[:5up3r53cr37]b64%
++User-Agent: curl/%VERSION
++Accept: */*
++
 +</protocol>
 +</verify>
 +</testcase>
