From: "Achmad Fathoni" <fathoni.id@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-l2tp: sync patch to 1.20.16
Date: Sun, 25 Aug 2024 08:49:32 +0000
Message-ID: <337199.patch.5edd62d85ec1@nixpkgs.nixlore.dev>
In-Reply-To: <337199@nixpkgs.nixlore.dev>
References: <337199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337199/commits/5edd62d85ec1e6a38328934a87d45a3f8059f056
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkmanager/l2tp/fix-paths.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/l2tp/fix-paths.patch b/pkgs/tools/networking/networkmanager/l2tp/fix-paths.patch
index d9ee0dd49975..854e77b4dc4c 100644
--- a/pkgs/tools/networking/networkmanager/l2tp/fix-paths.patch
+++ b/pkgs/tools/networking/networkmanager/l2tp/fix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/shared/utils.c b/shared/utils.c
-index 453e277..28716a5 100644
+index ce5b5e1..898d209 100644
 --- a/shared/utils.c
 +++ b/shared/utils.c
-@@ -39,7 +39,7 @@ check_ipsec_daemon(const char *path)
+@@ -59,7 +59,7 @@ require_libreswan_ipsec_auto(const char *path)
  const char *
  nm_find_ipsec(void)
  {
@@ -11,7 +11,7 @@ index 453e277..28716a5 100644
                                                 "/sbin/ipsec",
                                                 "/usr/sbin/ipsec",
                                                 "/usr/local/sbin/ipsec",
-@@ -70,7 +70,7 @@ nm_find_l2tpd(NML2tpL2tpDaemon *l2tp_daemon)
+@@ -90,7 +90,7 @@ nm_find_l2tpd(NML2tpL2tpDaemon *l2tp_daemon)
                                                 "/usr/local/sbin/kl2tpd",
                                                 NULL};
  
