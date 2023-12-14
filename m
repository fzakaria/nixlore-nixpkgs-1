From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aliases: convert `urlview` throw to a oneliner
Date: Thu, 14 Dec 2023 19:15:09 +0000
Message-ID: <274280.patch.3abaf0af0636@nixpkgs.nixlore.dev>
In-Reply-To: <274280@nixpkgs.nixlore.dev>
References: <274280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274280/commits/3abaf0af063668d4a887591dcdf9a57cbe86102d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really, really hope that nobody actually tries to parse Nix code and blindly relies on how it's structured though.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/aliases.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1ca4627fb7cb..6ed751cdbf35 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -963,10 +963,7 @@ mapAliases ({
   unifi-poller = unpoller; # Added 2022-11-24
   unifiStable = unifi6; # Added 2020-12-28
   untrunc = untrunc-anthwlock; # Added 2021-02-01
-  urlview = throw ''
-    'urlview' has been dropped because it's unmaintained.
-    Consider switching to an alternative such as `pkgs.extract_url` or `pkgs.urlscan`.
-  ''; # Added 2023-12-14
+  urlview = throw "'urlview' has been dropped because it's unmaintained. Consider switching to an alternative such as `pkgs.extract_url` or `pkgs.urlscan`."; # Added 2023-12-14
   urxvt_autocomplete_all_the_things = rxvt-unicode-plugins.autocomplete-all-the-things; # Added 2020-02-02
   urxvt_bidi = rxvt-unicode-plugins.bidi; # Added 2020-02-02
   urxvt_font_size = rxvt-unicode-plugins.font-size; # Added 2020-02-02
