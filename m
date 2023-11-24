From: "Miguel de la Cruz" <miguel@mcrx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove duplicated flags
Date: Fri, 24 Nov 2023 20:21:04 +0000
Message-ID: <269709.patch.ef5953e92b58@nixpkgs.nixlore.dev>
In-Reply-To: <269709@nixpkgs.nixlore.dev>
References: <269709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269709/commits/ef5953e92b58b2d6dafb389810e054d641c54a5e
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mmctl/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/mmctl/default.nix b/pkgs/tools/misc/mmctl/default.nix
index 4344211de288..197d145fc6c7 100644
--- a/pkgs/tools/misc/mmctl/default.nix
+++ b/pkgs/tools/misc/mmctl/default.nix
@@ -28,9 +28,7 @@ buildGoModule rec {
     "-X github.com/mattermost/mattermost/server/public/model.Version=${version}"
     "-X github.com/mattermost/mattermost/server/public/model.BuildNumber=${version}-nixpkgs"
     "-X github.com/mattermost/mattermost/server/public/model.BuildDate=1970-01-01"
-    "-X github.com/mattermost/mattermost/server/public/model.BuildDate=n/a"
     "-X github.com/mattermost/mattermost/server/public/model.BuildHash=v${version}"
-    "-X github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=v${version}"
     "-X github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none"
     "-X github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=false"
   ];
