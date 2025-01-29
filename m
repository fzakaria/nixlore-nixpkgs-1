From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lib.licenses: add teamspeak license
Date: Wed, 29 Jan 2025 13:18:55 +0000
Message-ID: <377748.patch.5d027edfc9ce@nixpkgs.nixlore.dev>
In-Reply-To: <377748@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748/commits/5d027edfc9cebeb9944f35a527ccae25635732fd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 11b0314e9d70..f72efa5a6145 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1197,6 +1197,45 @@ lib.mapAttrs mkLicense ({
     redistributable = false; # only free to redistribute "for non-commercial purposes"
   };
 
+  teamspeak = {
+    fullName = "Teamspeak client license";
+    url = "https://www.teamspeak.com/en/privacy-and-terms/";
+    free = false;
+    redistributable = true; # we got a permit to redistribute it:
+    # License issues:
+    # Date: Mon, 10 Dec 2007 19:55:16 -0500
+    # From: TeamSpeak Sales <sales@tritoncia.com>
+    # To: 'Marc Weber' <marco-oweber@gmx.de>
+    # Subject: RE: teamspeak on nix?
+    #
+    # Yes, that would be fine.  As long as you are not renting servers or selling
+    # TeamSpeak then you are more than welcome to distribute it.
+    #
+    # Thank you,
+    #
+    # TeamSpeak Sales Team
+    # ________________________________
+    # e-Mail: sales@tritoncia.com
+    # TeamSpeak: http://www.TeamSpeak.com
+    # Account Login: https://sales.TritonCIA.com/users
+    #
+    #
+    #
+    # -----Original Message-----
+    # From: Marc Weber [mailto:marco-oweber@gmx.de]
+    # Sent: Monday, December 10, 2007 5:03 PM
+    # To: sales@tritoncia.com
+    # Subject: teamspeak on nix?
+    #
+    # Hello,
+    #
+    # nix is very young software distribution system (http://nix.cs.uu.nl/)
+    # I'd like to ask wether you permit us to add teamspeak (server/ client?)
+    #
+    # Sincerly
+    # Marc Weber (small nix contributor)
+  };
+
   tsl = {
     shortName = "TSL";
     fullName = "Timescale License Agreegment";
