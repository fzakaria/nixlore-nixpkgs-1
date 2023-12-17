From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 19:39:34 +0000
Message-ID: <268806.c1859261302@nixpkgs.nixlore.dev>
In-Reply-To: <268806@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#issuecomment-1859261302
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed:
```diff
diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 1bf6ac7e031a..05fc6ba670fa 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -10,7 +10,7 @@

 callPackage ../nginx/generic.nix args rec {
   version = "1.4.0";
-  pname = if withQuic then "AngieQuic" else "Angie";
+  pname = if withQuic then "angieQuic" else "angie";

   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
```
