From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] downgrade Cargo.lock file to 3.2.0
Date: Fri, 21 Jun 2024 17:52:52 +0000
Message-ID: <321573.patch.e6b1ff5167a4@nixpkgs.nixlore.dev>
In-Reply-To: <321573@nixpkgs.nixlore.dev>
References: <321573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321573/commits/e6b1ff5167a4101bf244403900567cc4916ed27f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23fa7cb9bd7269dfcd72b53caa1b395070a16d4d)
---
 .../networking/instant-messengers/cinny-desktop/Cargo.lock  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/Cargo.lock b/pkgs/applications/networking/instant-messengers/cinny-desktop/Cargo.lock
index d27850db6ef2..07f897d9fa66 100644
--- a/pkgs/applications/networking/instant-messengers/cinny-desktop/Cargo.lock
+++ b/pkgs/applications/networking/instant-messengers/cinny-desktop/Cargo.lock
@@ -424,7 +424,7 @@ dependencies = [
 
 [[package]]
 name = "cinny"
-version = "3.2.1"
+version = "3.2.0"
 dependencies = [
  "serde",
  "serde_json",
@@ -2933,9 +2933,9 @@ dependencies = [
 
 [[package]]
 name = "serde_json"
-version = "1.0.108"
+version = "1.0.107"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3d1c7e3eac408d115102c4c24ad393e0821bb3a5df4d506a80f85f7a742a526b"
+checksum = "6b420ce6e3d8bd882e9b243c6eed35dbc9a6110c9769e74b584e0d68d1f20c65"
 dependencies = [
  "itoa 1.0.4",
  "ryu",
