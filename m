From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] notmuch-addrlookup: set meta.mainProgram
Date: Tue, 12 Dec 2023 01:49:09 +0000
Message-ID: <273691.patch.2e9caa02451b@nixpkgs.nixlore.dev>
In-Reply-To: <273691@nixpkgs.nixlore.dev>
References: <273691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273691/commits/2e9caa02451bfad60d4c73cec26a13215251d81e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01abc57bf356e8470a1b16f15c2ddd720eb95aad)
---
 .../networking/mailreaders/notmuch-addrlookup/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/notmuch-addrlookup/default.nix b/pkgs/applications/networking/mailreaders/notmuch-addrlookup/default.nix
index 3ba78c743928..8fc12d5fd170 100644
--- a/pkgs/applications/networking/mailreaders/notmuch-addrlookup/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch-addrlookup/default.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ mog ];
     platforms = platforms.unix;
     license = licenses.mit;
+    mainProgram = "notmuch-addrlookup";
   };
 }
