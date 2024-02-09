From: "Aurelia" <aurelia@acuteaura.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulatorstation-de: add retroarch cores for user-local nix profile
Date: Fri, 09 Feb 2024 21:23:31 +0000
Message-ID: <287583.patch.f548406d8103@nixpkgs.nixlore.dev>
In-Reply-To: <287583@nixpkgs.nixlore.dev>
References: <287583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287583/commits/f548406d8103e0dd5649803e7c00cbf1f5d98f1b
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../em/emulationstation-de/001-add-nixpkgs-retroarch-cores.patch | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/em/emulationstation-de/001-add-nixpkgs-retroarch-cores.patch b/pkgs/by-name/em/emulationstation-de/001-add-nixpkgs-retroarch-cores.patch
index 15938826ef80..163b6701a160 100644
--- a/pkgs/by-name/em/emulationstation-de/001-add-nixpkgs-retroarch-cores.patch
+++ b/pkgs/by-name/em/emulationstation-de/001-add-nixpkgs-retroarch-cores.patch
@@ -6,6 +6,7 @@
              <entry>/usr/pkg/lib/libretro</entry>
 +            <!-- NixOS / Nixpkgs -->
 +            <entry>/run/current-system/sw/lib/retroarch/cores</entry>
++            <entry>~/.nix-profile/lib/retroarch/cores/</entry>
          </rule>
      </core>
      <emulator name="3DSEN-WINDOWS">
