From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Plasma 6.2.4 -> 6.2.5
Date: Wed, 01 Jan 2025 09:33:45 +0000
Message-ID: <369910.patch.770295c2290d@nixpkgs.nixlore.dev>
In-Reply-To: <369910@nixpkgs.nixlore.dev>
References: <369910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369910/commits/770295c2290d0b2773c21b593e8c5754e1fb304c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f711bf972b3395a419141ee9be7ff950cebb3a30)
---
 pkgs/kde/generated/sources/plasma.json | 404 ++++++++++++-------------
 1 file changed, 202 insertions(+), 202 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index 32469681630c..70357307b834 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -1,332 +1,332 @@
 {
   "bluedevil": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/bluedevil-6.2.4.tar.xz",
-    "hash": "sha256-5mSo3RvlVwNWki7IV4vZGi24ZlamdsHIbbnDzv2+ogI="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/bluedevil-6.2.5.tar.xz",
+    "hash": "sha256-Tl9D6d2ddZDimkMhSK1Rq7vTHPMChXMUJfW+jyRE8ro="
   },
   "breeze": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/breeze-6.2.4.tar.xz",
-    "hash": "sha256-TZYTiWCC8zZBOrsk74+NhlE/fpmkwLzfL0XNfFu9fCA="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/breeze-6.2.5.tar.xz",
+    "hash": "sha256-HTvUSBu3zSdKE6xdWFK+Uf8pdeYghy38IvvVMbrQTiU="
   },
   "breeze-grub": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/breeze-grub-6.2.4.tar.xz",
-    "hash": "sha256-gUbx1po18gP1XIZXwzlVkvEiEU+8yXV8/NJXukRQrIs="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/breeze-grub-6.2.5.tar.xz",
+    "hash": "sha256-AotNwvjw9mMDnl64Ayh8X549xPXz5f16RPxx1nbcOYk="
   },
   "breeze-gtk": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/breeze-gtk-6.2.4.tar.xz",
-    "hash": "sha256-YQwk1Ghr4IqSM3UWtn6fCcfjZd3cPgKXbSSvNkIzvKA="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/breeze-gtk-6.2.5.tar.xz",
+    "hash": "sha256-IRXwC7zvjmulckfpxs4WM97fNw+S2gHS/Eqvyhp0018="
   },
   "breeze-plymouth": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/breeze-plymouth-6.2.4.tar.xz",
-    "hash": "sha256-IaISI1lhDkM6NiCDYKt4NL/JHHIixqHV7d2ZI9yyDtw="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/breeze-plymouth-6.2.5.tar.xz",
+    "hash": "sha256-4D/NjM4Z3pjxstrzlw29WeF/Wfm2iN7/xOSgd6um4Uo="
   },
   "discover": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/discover-6.2.4.tar.xz",
-    "hash": "sha256-YZqKgGcPUtALvmfa6iLR2w18m0S1eGXclyVYBhutFCc="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/discover-6.2.5.tar.xz",
+    "hash": "sha256-jMu4gTkqS61UCrC7RlY3oOIG72tT578C5xvI+2RTpKQ="
   },
   "drkonqi": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/drkonqi-6.2.4.tar.xz",
-    "hash": "sha256-qXCmXNwUaQWKfMZS3SzM0NazAq6QapMgjTXYINtXMtg="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/drkonqi-6.2.5.tar.xz",
+    "hash": "sha256-+V7FbHAuscukhBH9FwnYcjhJ43D/jqaZgUgtbzpdXHM="
   },
   "flatpak-kcm": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/flatpak-kcm-6.2.4.tar.xz",
-    "hash": "sha256-EPiyGLMv1NCDexfov4duE2ZgR8k4+6I9d730CcOyPoM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/flatpak-kcm-6.2.5.tar.xz",
+    "hash": "sha256-JshyE62aOUorPcZhYFHWfFyqMji6qoipr7mV3YlnOy4="
   },
   "kactivitymanagerd": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kactivitymanagerd-6.2.4.tar.xz",
-    "hash": "sha256-F2csZVAMcx7rPENknPUuyuEVrf0ZQsJFmQVezj5KkNo="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kactivitymanagerd-6.2.5.tar.xz",
+    "hash": "sha256-824bvFwQD0w50a8AegPEdOo90VhFkgKf4k+72xz52tY="
   },
   "kde-cli-tools": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kde-cli-tools-6.2.4.tar.xz",
-    "hash": "sha256-EXrLp9aABuApn9aBKLb+VIWekg4OOKTzlJmKuIER2ec="
-  },
-  "kdecoration": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kdecoration-6.2.4.tar.xz",
-    "hash": "sha256-rGRbTVgtEQJYaUqeLqK/Zfu9S9WOnen5NUeGOXvE9xo="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kde-cli-tools-6.2.5.tar.xz",
+    "hash": "sha256-HdpX90lQYKCGZYeWUZ1o1U9efaThL6bY1L9GFKxygAI="
   },
   "kde-gtk-config": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kde-gtk-config-6.2.4.tar.xz",
-    "hash": "sha256-6AGhYuhZdmGCvM/S1KvXCT273pUYPidq1N6BkhUeVkU="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kde-gtk-config-6.2.5.tar.xz",
+    "hash": "sha256-KD+YA6FfE3NN5imFWPh1QGpcfA6kbp/7pWR/SAv8alg="
+  },
+  "kdecoration": {
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kdecoration-6.2.5.tar.xz",
+    "hash": "sha256-cmxYzUs0/ElUZXhyekR8diQpOK3Vdyks0zS9YL+djyY="
   },
   "kdeplasma-addons": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kdeplasma-addons-6.2.4.tar.xz",
-    "hash": "sha256-0JnCk13XTrL0mWOHG34m+FS+QOTXdz/Jodash5/Rb5E="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kdeplasma-addons-6.2.5.tar.xz",
+    "hash": "sha256-V9E41RAa27gJLEJMWM63Ph0F0Mzj7Eo1RDJ0Tb0X5CY="
   },
   "kgamma": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kgamma-6.2.4.tar.xz",
-    "hash": "sha256-c6dF/GbNFOqm4TNQw4aDpQRRJYh6GPRh6ytk5Q5qGSI="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kgamma-6.2.5.tar.xz",
+    "hash": "sha256-Pfdc3LAgrP0hbppyJATTgcik2XJivoX2cEsYnmZWEM4="
   },
   "kglobalacceld": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kglobalacceld-6.2.4.tar.xz",
-    "hash": "sha256-0ikE4sg0LbzPeoGX0mDMDff17KWuZZq4ExVXPbgNNno="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kglobalacceld-6.2.5.tar.xz",
+    "hash": "sha256-lLXMN4DKawdAk8SH7J5sNGD2Na5RRXgPh8D+hITYxsk="
   },
   "kinfocenter": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kinfocenter-6.2.4.tar.xz",
-    "hash": "sha256-a92mBn9tEVaiWKQ6Vtc0EmIP8iSwZAs+pCSt8SIwO6I="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kinfocenter-6.2.5.tar.xz",
+    "hash": "sha256-nth+2zokJWGJ+Nx5yCG49FWJqrcDLY3eeNXZTPBjn/k="
   },
   "kmenuedit": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kmenuedit-6.2.4.tar.xz",
-    "hash": "sha256-F09b+xdGQre3JEXylNQQz6zK9lczUMFK9xHkjchWrfk="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kmenuedit-6.2.5.tar.xz",
+    "hash": "sha256-CQhkX0/CSgCwI9BTfKxt7nt6utdceYC0oBxsCY3taEo="
   },
   "kpipewire": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kpipewire-6.2.4.tar.xz",
-    "hash": "sha256-duRWIGqfbpIssQYUR2oZaC+MJ5V8XImY8dGg2tuUyms="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kpipewire-6.2.5.tar.xz",
+    "hash": "sha256-20LVgfDKQnvYDuamfR+pzvARFCZsmu5/qizsvZc+Yxk="
   },
   "krdp": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/krdp-6.2.4.tar.xz",
-    "hash": "sha256-9iKdH3zPzjTXLmVl2LTL3HbvNXmHlM0u0llPca6DV7s="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/krdp-6.2.5.tar.xz",
+    "hash": "sha256-Go0349uR6AyuniK/HFmGmFxCed4kVrp7xIHHJcNKc/w="
   },
   "kscreen": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kscreen-6.2.4.tar.xz",
-    "hash": "sha256-P2YMmOaYtTqU6rdfVd1W4q/y3HrjTIvmmHVGZZnnsAI="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kscreen-6.2.5.tar.xz",
+    "hash": "sha256-YjfEf+cDhNEObyDX8FjGqsylGkk9qSgHf87JGw72lkI="
   },
   "kscreenlocker": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kscreenlocker-6.2.4.tar.xz",
-    "hash": "sha256-Ep0Qw4kiIhaNu/gM29qBCtBiwm3lH3y8JZDmVfVTyxY="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kscreenlocker-6.2.5.tar.xz",
+    "hash": "sha256-Oj7S0EA5TcKoDPJc3SpsQCIUaspU5yxErxbomC6Ljk4="
   },
   "ksshaskpass": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/ksshaskpass-6.2.4.tar.xz",
-    "hash": "sha256-PdkdLhg+9eISmBvSYzkZidKrb8kk+TVROKurB/LKv78="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/ksshaskpass-6.2.5.tar.xz",
+    "hash": "sha256-heccgDfV0hmfhhrnBxifQqfK7S8DdD6oO3Vww0oR63I="
   },
   "ksystemstats": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/ksystemstats-6.2.4.tar.xz",
-    "hash": "sha256-SalO8F5qsOjw/1onIZTzTYpNVy/nn8q2XJbqLsFGDEM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/ksystemstats-6.2.5.tar.xz",
+    "hash": "sha256-7/9W9V5v5e1CMaR6RMjQjT1G/RDXTRhjRO9PL82VlaE="
   },
   "kwallet-pam": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kwallet-pam-6.2.4.tar.xz",
-    "hash": "sha256-CwShwte6T9wgoHY3J6XNQ2ItKHRSPdn9gzuRLBEB1eM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kwallet-pam-6.2.5.tar.xz",
+    "hash": "sha256-AWjU8jl64omuAnp9ICsP/V+NehmyM+v6ZBe4Q4Qb/UQ="
   },
   "kwayland": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kwayland-6.2.4.tar.xz",
-    "hash": "sha256-9P5pl4+OmwxABYAZeC8Tv913DPVF2TJaezeIJvDNNKw="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kwayland-6.2.5.tar.xz",
+    "hash": "sha256-KheozlZD/VHDz3h1QgMsEFDaOh+wDcyaMt6iiL0419I="
   },
   "kwayland-integration": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kwayland-integration-6.2.4.tar.xz",
-    "hash": "sha256-NH+TvNhLkNvMIhGMHYl/T3zWhmTA6H9rhm1SQABv4js="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kwayland-integration-6.2.5.tar.xz",
+    "hash": "sha256-Brb7fdzxnHJ3FvR2tyJOIw9Jhsfj02Bm6RiFn9w7RBM="
   },
   "kwin": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kwin-6.2.4.tar.xz",
-    "hash": "sha256-1LeOvclDLLHiJGIaxDz7gbktvO4DSv6Qu+tbIvIY8yE="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kwin-6.2.5.tar.xz",
+    "hash": "sha256-XMRQpuQRBcjEmSm3JVCzMSN/lqr7KUaQ9HB73F93aEg="
   },
   "kwrited": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/kwrited-6.2.4.tar.xz",
-    "hash": "sha256-VbZkMQ2Y0uJtMEh49qLn3BWsMrlBB2rmozkeBJw+m2Y="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/kwrited-6.2.5.tar.xz",
+    "hash": "sha256-BHlPEJF6CpQWeWIBXPuwV8mAIGH/+RsCfeAaPmk315I="
   },
   "layer-shell-qt": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/layer-shell-qt-6.2.4.tar.xz",
-    "hash": "sha256-ABiXp9SZGp6VvnMVLZUTZizH2KUyEXAtkG1Ze3PO2HI="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/layer-shell-qt-6.2.5.tar.xz",
+    "hash": "sha256-vAmHAhjfOHw3e60v7UsqjzkSHdvcXGuyikC+DBsADHc="
   },
   "libkscreen": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/libkscreen-6.2.4.tar.xz",
-    "hash": "sha256-PMBtXFYatNvtvFSKRlURnoYcSsKeVl/1hGJz8MdunLQ="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/libkscreen-6.2.5.tar.xz",
+    "hash": "sha256-Xtr2+i7tbdzvS8R59LsV00gay2Ct8BUOn5oTgmB7vLg="
   },
   "libksysguard": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/libksysguard-6.2.4.tar.xz",
-    "hash": "sha256-95n5Dv07Pg6hexlpuwzFdEx3YuoW0SixtNMd+njMWK4="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/libksysguard-6.2.5.tar.xz",
+    "hash": "sha256-lpTz1rUHi02C645u006yDi0QntfCI0xZpkC8MvMcdqs="
   },
   "libplasma": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/libplasma-6.2.4.tar.xz",
-    "hash": "sha256-Zu2hRftX3MWF25f9flQ/LN/HRc64PBbL49CAk59bGxQ="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/libplasma-6.2.5.tar.xz",
+    "hash": "sha256-r3cPX++XhRLHBJGIlRb7dp00DwCgInCYfS0dF3U2WOw="
   },
   "milou": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/milou-6.2.4.tar.xz",
-    "hash": "sha256-tHpjWQSneqgvsC2WoCYQAMyV2gHQdJjqnynUwHQ3dfk="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/milou-6.2.5.tar.xz",
+    "hash": "sha256-gzvK6v4pLoXv81PgmwYx9gOuISHo0db+BhsfYyAXrM8="
   },
   "ocean-sound-theme": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/ocean-sound-theme-6.2.4.tar.xz",
-    "hash": "sha256-e1SSq62KddJC54g5XNoFTez8hdD/IhvOBbkkUY8WMAo="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/ocean-sound-theme-6.2.5.tar.xz",
+    "hash": "sha256-AX0yXsZzu4DfykQrdu9xoXLMomkRwoojDMc5KwFdxQU="
   },
   "oxygen": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/oxygen-6.2.4.tar.xz",
-    "hash": "sha256-hmpYvaPzYfKweMRHuViFudOQXYCyhUVIYRk9PoY6FFI="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/oxygen-6.2.5.tar.xz",
+    "hash": "sha256-bXct1QnCv9A9f4AeRe/xUfNEFykAuuBbsW2LovjTt9w="
   },
   "oxygen-sounds": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/oxygen-sounds-6.2.4.tar.xz",
-    "hash": "sha256-eWe8OSAwNyWq4bVwAfIZKwaiUIT787joRfXwUaViWN4="
-  },
-  "plasma5support": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma5support-6.2.4.tar.xz",
-    "hash": "sha256-Izu9w/HAuKy7cQ9TxjCDWcMVtpmVj2eEs0Z/RyT5PY0="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/oxygen-sounds-6.2.5.tar.xz",
+    "hash": "sha256-7gg8Zyt2AF3940CQLPAwLKCBs1nKpWZnkzTaln6PdbQ="
   },
   "plasma-activities": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-activities-6.2.4.tar.xz",
-    "hash": "sha256-fJddJCHmeS6MPMpfImEdrFX0Th7IZI35dxLwDLuQfMs="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-activities-6.2.5.tar.xz",
+    "hash": "sha256-d+pznHzlFw2S141vN2XhmjLw4kt0H1JVVdWdx94V5sc="
   },
   "plasma-activities-stats": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-activities-stats-6.2.4.tar.xz",
-    "hash": "sha256-wicYULV7DaboTmEEnD3W1gJE5HSCJFZyqcIg3r8EzLs="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-activities-stats-6.2.5.tar.xz",
+    "hash": "sha256-zduiWSRlHg9d50pvqryJkDAYV7sx9O5KwfadegxIUyw="
   },
   "plasma-browser-integration": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-browser-integration-6.2.4.tar.xz",
-    "hash": "sha256-UEvhuwyyKxoTwLdHE1FnL7o6Rr3I5XJNS6QBPo8tY80="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-browser-integration-6.2.5.tar.xz",
+    "hash": "sha256-JdqQUWafIKG/m9iYfZViGy5mQTGjw4cBo8Xi+G2bXc4="
   },
   "plasma-desktop": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-desktop-6.2.4.tar.xz",
-    "hash": "sha256-gfKrQM3sMykYyQsbcyq7KqDAUChU5IuPoG+4K1KSTaM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-desktop-6.2.5.tar.xz",
+    "hash": "sha256-tz0pICAxtwSUhdhOYV170KPKiQ3LLCLYEW64/m/p0Gg="
   },
   "plasma-dialer": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-dialer-6.2.4.tar.xz",
-    "hash": "sha256-sdHANPIayXww+bEsnJmPzaJk02cn0v1GSU5lWuecgWc="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-dialer-6.2.5.tar.xz",
+    "hash": "sha256-DWTYOXsRAbqJgyvjbyKazthzFQpUHRECNbXQWawPYEY="
   },
   "plasma-disks": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-disks-6.2.4.tar.xz",
-    "hash": "sha256-cysnzgdv3/7LAbVRhNSVfoWSFhdk5XmDXVnlz/XnJGo="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-disks-6.2.5.tar.xz",
+    "hash": "sha256-m1FKt/sL3gyxhxM0zp6oEV2JjdKJDpbuBo6lpCm+f3U="
   },
   "plasma-firewall": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-firewall-6.2.4.tar.xz",
-    "hash": "sha256-mrcISNBhbwjk8nuzHCN0aqNdgA2bdIKR6qB43RmZPVU="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-firewall-6.2.5.tar.xz",
+    "hash": "sha256-8Om32kgaODrEURIQuqmYuMJjYB8YIRsGVfXJ2YFX2mk="
   },
   "plasma-integration": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-integration-6.2.4.tar.xz",
-    "hash": "sha256-jT2bAirvQRo2qtpWSTGq1OyB34uO9uP0CR42JSIpXMc="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-integration-6.2.5.tar.xz",
+    "hash": "sha256-V5XlIoXe6hCHf9VkdEc9BhBxy0JbqHzvM2aDLVB2Ryk="
   },
   "plasma-mobile": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-mobile-6.2.4.tar.xz",
-    "hash": "sha256-7RmOzJAr3Ow9Zr8ePWBCFFDsP13qdLE5WqaifR7uoK8="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-mobile-6.2.5.tar.xz",
+    "hash": "sha256-rs65urOS/D2f3qWRPCAqEQeMQGB5SSdyJYG9iOxlGNI="
   },
   "plasma-nano": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-nano-6.2.4.tar.xz",
-    "hash": "sha256-X29HKQk7mLclZADJD2m+qgOZ/Qnq3RSN4BBFTYo4WiE="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-nano-6.2.5.tar.xz",
+    "hash": "sha256-czQB7HQ2hPWdrSGa1+ucFW3XMLjhcmv1WA2HlInfGsk="
   },
   "plasma-nm": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-nm-6.2.4.tar.xz",
-    "hash": "sha256-9DY/MnzNdX+wE91L8pkqN6WNtrZifPLQEPMNWvr9gyo="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-nm-6.2.5.tar.xz",
+    "hash": "sha256-FG12k2zphViDmpp88w+pUbfubNPap8MtcczfFXpPbGg="
   },
   "plasma-pa": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-pa-6.2.4.tar.xz",
-    "hash": "sha256-J2V1s4HCYIAnmlrPh69kJQJtLuvhqQZQc4P18J5oGlc="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-pa-6.2.5.tar.xz",
+    "hash": "sha256-UXkzen6sQUWpU7RhRtSJmUXZxDNzrWD3ZpL/xCzxnUc="
   },
   "plasma-sdk": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-sdk-6.2.4.tar.xz",
-    "hash": "sha256-V29qp1HZ0s9mzfCVYs6G7QLLv3PlrlzL0G4B+BY7iHg="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-sdk-6.2.5.tar.xz",
+    "hash": "sha256-dr1i5e89nnF/fEX/WGOHMrgH56UTlCxiRywCsLKuNRE="
   },
   "plasma-systemmonitor": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-systemmonitor-6.2.4.tar.xz",
-    "hash": "sha256-R5a1pXH/Q5b9R1WxsJCyfCP6WWuHFcMs5KAxXRLIBkw="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-systemmonitor-6.2.5.tar.xz",
+    "hash": "sha256-lXXUVi5oIJYnruLzWAcLCRIsw+Cf7lDJBFHfUr8Asso="
   },
   "plasma-thunderbolt": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-thunderbolt-6.2.4.tar.xz",
-    "hash": "sha256-xDXVALHA+iwYSFGtPqIFzWBlGgqqoxqeb82I4K7vtnA="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-thunderbolt-6.2.5.tar.xz",
+    "hash": "sha256-5sOMf+hE66ay04oGzz6fLFHpiYk5ZeFoORfEbZTrJNo="
   },
   "plasma-vault": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-vault-6.2.4.tar.xz",
-    "hash": "sha256-ypk008ov5VYzxCkwIGj4F3i/SmLiIFnuK2qglQ6WhsM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-vault-6.2.5.tar.xz",
+    "hash": "sha256-a35z/DnGu14sBlc++IqJSO6lcGCKjh5J2RI4mu+lC04="
   },
   "plasma-welcome": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-welcome-6.2.4.tar.xz",
-    "hash": "sha256-2QnEefl0eZZCMv2h+AsFOlTDp0jlEnwhG5OHB2LmtlM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-welcome-6.2.5.tar.xz",
+    "hash": "sha256-6aKuDK2C75/q50cfYlYo199wmCVeqO5x+reO1IU5Jho="
   },
   "plasma-workspace": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-workspace-6.2.4.tar.xz",
-    "hash": "sha256-Mqo72inXt2p9rn4fjJeJz+f2CeuHjhp5PbSxSQyjwXQ="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-workspace-6.2.5.tar.xz",
+    "hash": "sha256-uCUR5G9i4bj2C5acgoyNjTL8eShAGnDMKMKfhfRsQS8="
   },
   "plasma-workspace-wallpapers": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plasma-workspace-wallpapers-6.2.4.tar.xz",
-    "hash": "sha256-63qSncfSVIsO59d3N/sPLrV1cfgjXjmM4bM+kuivqls="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma-workspace-wallpapers-6.2.5.tar.xz",
+    "hash": "sha256-2LB6LMPTTRNDTzog6aSW7XUCgFJi47sYnrhG1XTxvIA="
+  },
+  "plasma5support": {
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plasma5support-6.2.5.tar.xz",
+    "hash": "sha256-ysUkSqKWGtAg7SxDQnOJ4II0guyxeZSLX9ayIWBuiwQ="
   },
   "plymouth-kcm": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/plymouth-kcm-6.2.4.tar.xz",
-    "hash": "sha256-KfzAFFAn7WHFgelog49vaCtVWwuo4ODtNtmupZ2ZoX0="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/plymouth-kcm-6.2.5.tar.xz",
+    "hash": "sha256-rfcELy5wmFWZUMQr1hAm/kYtZs1/u9u5l7RY9plrEEg="
   },
   "polkit-kde-agent-1": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/polkit-kde-agent-1-6.2.4.tar.xz",
-    "hash": "sha256-Et5F4Vcjm1gfIb3Zo+2j/3O8VTALqXmkLJeZ8bd1P40="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/polkit-kde-agent-1-6.2.5.tar.xz",
+    "hash": "sha256-sf+z5ETGxT24Iqj7THUFw48mE6gSrhe+JDTgL1DCk/s="
   },
   "powerdevil": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/powerdevil-6.2.4.tar.xz",
-    "hash": "sha256-F8RA19WWvgd5f2BJhcSyX5KXEoqv1vEbiKSpr+IL3a8="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/powerdevil-6.2.5.tar.xz",
+    "hash": "sha256-cCUDltXvrkvn0yAb6Hjg41/Y2b+zkGYNXgOUgosfRks="
   },
   "print-manager": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/print-manager-6.2.4.tar.xz",
-    "hash": "sha256-4Ly5GtOxnkJZp6NQl/cYedLv5tlmUhl5Az+x6R/GuJU="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/print-manager-6.2.5.tar.xz",
+    "hash": "sha256-BWAW67df4Co/LnG/pnmAbAwNwgvcZ240NFwu0Etf6sw="
   },
   "qqc2-breeze-style": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/qqc2-breeze-style-6.2.4.tar.xz",
-    "hash": "sha256-rAKm2xTlOXlvxSVfUS+o1qSOKkyq2sKD72sZDnBHEXo="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/qqc2-breeze-style-6.2.5.tar.xz",
+    "hash": "sha256-OAy2NpbKISYmVlnGGOBWNhk/KOf2pZc0HrkVr13R0Q8="
   },
   "sddm-kcm": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/sddm-kcm-6.2.4.tar.xz",
-    "hash": "sha256-foYsQNW82GlD89vlhVg6pVXU+gvDEqf87csxbq3fsdc="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/sddm-kcm-6.2.5.tar.xz",
+    "hash": "sha256-+kARFrz8aQ/SVXwWzzlGH6nW4d4NkXpPSf+S431f31Y="
   },
   "spacebar": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/spacebar-6.2.4.tar.xz",
-    "hash": "sha256-vvdBZWaHLdxgLATJhgjSCnK3HMWSz3OAwst0HUusilg="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/spacebar-6.2.5.tar.xz",
+    "hash": "sha256-+La9PZgNuwCvjzMHAw6gXq2m2qzT5fI+wXki5mWPV6I="
   },
   "systemsettings": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/systemsettings-6.2.4.tar.xz",
-    "hash": "sha256-YXnzPDWPm5Zub7eaftYnF6qOdJdZVudasPp4clCHwVY="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/systemsettings-6.2.5.tar.xz",
+    "hash": "sha256-tQIvKUMl29PaFqvvtSoSwBjHOjx47aAy34kXPGmr03U="
   },
   "wacomtablet": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/wacomtablet-6.2.4.tar.xz",
-    "hash": "sha256-P68lefv+ibKaLlRIV7lymRFCmD8i1h4xbwnh1L/PYOM="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/wacomtablet-6.2.5.tar.xz",
+    "hash": "sha256-5bNvjj5W1VwphX1tp8HjzsU49wPfihAldmOIoHrPOHs="
   },
   "xdg-desktop-portal-kde": {
-    "version": "6.2.4",
-    "url": "mirror://kde/stable/plasma/6.2.4/xdg-desktop-portal-kde-6.2.4.tar.xz",
-    "hash": "sha256-2vLYdp0PRSZO8fSLY/UnREYiJXT/gy5A8h0GpMOCLR0="
+    "version": "6.2.5",
+    "url": "mirror://kde/stable/plasma/6.2.5/xdg-desktop-portal-kde-6.2.5.tar.xz",
+    "hash": "sha256-Hoa/b33EM0AK3pM0dnHsnK2I44JTbdMJMAMORRRiOvE="
   }
 }
\ No newline at end of file
