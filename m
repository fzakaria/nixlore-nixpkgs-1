From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/hyprland: add fufexan as maintainer
Date: Thu, 30 May 2024 08:01:03 +0000
Message-ID: <315827.patch.98f9f9951aa9@nixpkgs.nixlore.dev>
In-Reply-To: <315827@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827/commits/98f9f9951aa9a2457fbaad18039bae477df0c32d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/315827#issuecomment-2139073465
---
 nixos/modules/programs/wayland/hyprland.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 1d6fe4f102cd..7e979f017c98 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -88,4 +88,6 @@ in
       "Nvidia patches are no longer needed"
     )
   ];
+
+  meta.maintainers = with lib.maintainers; [ fufexan ];
 }
