From: "Nick Dichev" <nick.dichev@fireworkhq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add pexpect and ptyprocess to buildInputs of aider-chat
Date: Thu, 12 Sep 2024 22:07:23 +0000
Message-ID: <341457.patch.be60d3450f68@nixpkgs.nixlore.dev>
In-Reply-To: <341457@nixpkgs.nixlore.dev>
References: <341457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341457/commits/be60d3450f68e7cb47f3359011cb378af38f3073
X-GitHub-Login: nickdichev-firework
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 4317402281b1..65edbeccc4ea 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -51,9 +51,11 @@ python3.pkgs.buildPythonApplication {
       numpy
       packaging
       pathspec
+      pexpect
       pillow
       playwright
       prompt-toolkit
+      ptyprocess
       pypager
       pypandoc
       pyperclip
