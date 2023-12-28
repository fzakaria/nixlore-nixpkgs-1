From: "Reed Riley" <reed@riley.engineer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mullvad: use hash instead of sha256 for patch
Date: Thu, 28 Dec 2023 07:48:26 +0000
Message-ID: <277268.patch.81928de5effa@nixpkgs.nixlore.dev>
In-Reply-To: <277268@nixpkgs.nixlore.dev>
References: <277268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277268/commits/81928de5effacfe2b09c73bae5f6f048efbb8898
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad/libwg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mullvad/libwg.nix b/pkgs/applications/networking/mullvad/libwg.nix
index 6ca08c2e2768..ab8565b5811c 100644
--- a/pkgs/applications/networking/mullvad/libwg.nix
+++ b/pkgs/applications/networking/mullvad/libwg.nix
@@ -27,7 +27,7 @@ buildGoModule {
    # https://github.com/mullvad/mullvadvpn-app/pull/5621
    (fetchpatch {
      url = "https://github.com/mullvad/mullvadvpn-app/commit/5dff68ac9c8ec26f1a39a7f44e3b684bb0833bf1.patch";
-     sha256 = "sha256-bUcDVmrrDblK7OJvHqf627vzVwmmvO2EL+sioAnZGbk=";
+     hash = "sha256-bUcDVmrrDblK7OJvHqf627vzVwmmvO2EL+sioAnZGbk=";
      relative = "wireguard/libwg";
    })
  ];
