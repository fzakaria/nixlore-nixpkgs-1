From: "j-brn" <me@jbrn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] looking-glass-client: enable support for opengl by default
Date: Tue, 12 Mar 2024 11:16:28 +0000
Message-ID: <295287.patch.9f6652732882@nixpkgs.nixlore.dev>
In-Reply-To: <295287@nixpkgs.nixlore.dev>
References: <295287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295287/commits/9f6652732882f32067f35bc44f5a5eee83fd8375
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't add any additional dependencies, so there is not really a reason
to disable it.
---
 .../virtualization/looking-glass-client/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index bd45e4ebff4e..b19117c73e97 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -31,7 +31,7 @@
 , pulseaudio
 , libsamplerate
 
-, openGLSupport ? false
+, openGLSupport ? true
 , xorgSupport ? true
 , waylandSupport ? true
 , pipewireSupport ? true
