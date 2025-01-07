From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add tmuxPlugins commit
Date: Tue, 07 Jan 2025 02:17:30 +0000
Message-ID: <371651.patch.3356026546ca@nixpkgs.nixlore.dev>
In-Reply-To: <371651@nixpkgs.nixlore.dev>
References: <371651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371651/commits/3356026546cafaa6f220e6afca51ec38162f483e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8cc0c8caba0e..9957db3b8f60 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -221,3 +221,5 @@ adb9714bd909df283c66bbd641bd631ff50a4260
 667d42c00d566e091e6b9a19b365099315d0e611
 84d4f874c2bac9f3118cb6907d7113b3318dcb5e
 
+# tmuxPlugins sha-to-sri.py script
+516b1e74c358a9c4b06e5591f8c1a2897aad0c33
