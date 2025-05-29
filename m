From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidenv: ndk: 28.0.13004108 -> 28.1.13356709; cmake: 3.31.6 -> 4.0.2; emulator: 35.5.8 -> 35.6.9
Date: Thu, 29 May 2025 16:23:51 +0000
Message-ID: <412123.patch.3833a09a71b4@nixpkgs.nixlore.dev>
In-Reply-To: <412123@nixpkgs.nixlore.dev>
References: <412123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412123/commits/3833a09a71b4191bf660ab6b910125fa058d439f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed the following automatic androidenv updates:

- ndk: 28.0.13004108 -> 28.1.13356709
- cmake: 3.31.6 -> 4.0.2
- emulator: 35.5.8 -> 35.6.9

Tests exited with status: 0

Last 100 lines of output:
```
/nix/store/vryxhh9i409xrsxb75ks0miqb7h97wpm-androidenv-test-suite
```

(cherry picked from commit 68995ee2b3936b87042e223a78a596b52378a70b)
---
 pkgs/development/mobile/androidenv/repo.json | 2507 ++++++++----------
 1 file changed, 1093 insertions(+), 1414 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 26dc4252f547..d0bed2fdbd75 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -91,7 +91,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -156,7 +156,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -233,7 +233,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -280,7 +280,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -357,7 +357,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -404,7 +404,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -483,7 +483,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -576,7 +576,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -669,7 +669,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -762,7 +762,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -855,7 +855,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -948,7 +948,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -1041,7 +1041,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -1134,7 +1134,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-23",
@@ -1227,7 +1227,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -1320,7 +1320,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -1413,7 +1413,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -1478,7 +1478,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -1543,7 +1543,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1608,7 +1608,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1673,7 +1673,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1738,7 +1738,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1803,7 +1803,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1869,7 +1869,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1900,7 +1900,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1931,7 +1931,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1960,7 +1960,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -2010,7 +2010,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -2036,7 +2036,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -2072,7 +2072,7 @@
         }
       },
       "displayName": "Google Play services",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -2101,7 +2101,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -2130,7 +2130,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -2168,7 +2168,7 @@
         }
       },
       "displayName": "Google Repository",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -2197,7 +2197,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -2226,7 +2226,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -2256,7 +2256,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -2285,7 +2285,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -2314,7 +2314,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20174,
+      "last-available-day": 20237,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -2984,7 +2984,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -3030,7 +3030,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -3078,7 +3078,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -3130,7 +3130,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -3179,7 +3179,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -3229,7 +3229,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -3275,7 +3275,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -3323,7 +3323,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -3375,7 +3375,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -3431,7 +3431,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -3470,7 +3470,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -3516,7 +3516,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -3564,7 +3564,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -3616,7 +3616,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -3672,7 +3672,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -3711,7 +3711,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -3757,7 +3757,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -3811,7 +3811,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -3863,7 +3863,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -3919,7 +3919,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -3965,7 +3965,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -4013,7 +4013,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -4065,7 +4065,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -4121,7 +4121,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -4167,7 +4167,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -4215,7 +4215,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -4267,7 +4267,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -4316,7 +4316,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -4353,7 +4353,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -4392,7 +4392,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -4438,7 +4438,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -4484,7 +4484,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -4530,7 +4530,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -4571,7 +4571,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -4623,7 +4623,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -4675,7 +4675,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -4727,7 +4727,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -4776,7 +4776,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -4815,7 +4815,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -4861,7 +4861,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -4907,7 +4907,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -4953,7 +4953,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -4994,7 +4994,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -5046,7 +5046,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -5098,7 +5098,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -5150,7 +5150,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -5199,7 +5199,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -5243,7 +5243,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -5282,7 +5282,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -5328,7 +5328,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -5374,7 +5374,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -5420,7 +5420,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -5461,7 +5461,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -5513,7 +5513,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -5565,7 +5565,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -5617,7 +5617,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -5673,7 +5673,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -5712,7 +5712,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -5758,7 +5758,7 @@
             }
           },
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -5804,7 +5804,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -5850,7 +5850,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -5898,7 +5898,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -5950,7 +5950,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -6002,7 +6002,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -6056,7 +6056,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -6112,7 +6112,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -6158,7 +6158,7 @@
             }
           },
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -6202,7 +6202,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -6241,7 +6241,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -6287,7 +6287,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -6333,7 +6333,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -6374,7 +6374,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -6426,7 +6426,7 @@
             }
           },
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -6478,7 +6478,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -6530,7 +6530,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -6584,7 +6584,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -6655,7 +6655,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -6701,7 +6701,7 @@
             }
           },
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -6752,7 +6752,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -6796,7 +6796,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -6840,7 +6840,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -6891,7 +6891,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -6958,7 +6958,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -7025,7 +7025,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -7094,7 +7094,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -7150,7 +7150,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -7201,7 +7201,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -7245,7 +7245,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -7289,7 +7289,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -7340,7 +7340,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -7407,7 +7407,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -7476,7 +7476,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -7537,7 +7537,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -7582,7 +7582,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -7628,7 +7628,7 @@
             }
           },
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -7679,7 +7679,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -7716,7 +7716,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -7753,7 +7753,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -7804,7 +7804,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -7871,7 +7871,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -7938,7 +7938,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -7997,7 +7997,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -8064,7 +8064,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -8131,7 +8131,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -8192,7 +8192,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -8252,7 +8252,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -8291,7 +8291,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -8354,7 +8354,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -8417,7 +8417,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -8468,7 +8468,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -8525,7 +8525,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -8582,7 +8582,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -8641,7 +8641,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -8722,7 +8722,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -8803,7 +8803,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -8864,7 +8864,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -8924,7 +8924,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -8957,8 +8957,8 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "56c0c2550580f2ba1b33009c77db017dbcb3d470",
-              "size": 827418923,
+              "sha1": "ef7b5554a5f77fb33c7965604552411c155a38ac",
+              "size": 649112314,
               "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-30_r12.zip"
             }
           ],
@@ -8969,11 +8969,11 @@
               }
             }
           },
-          "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
-          "path": "system-images/android-30/android-wear/arm64-v8a",
+          "path": "system-images/android-30/android-wear-cn/arm64-v8a",
           "revision": "30-android-wear-arm64-v8a",
           "revision-details": {
             "major:0": "12"
@@ -8991,7 +8991,7 @@
               "id:0": "android-wear"
             },
             "tag:2": {
-              "display:1": "Wear OS 3",
+              "display:1": "China version of Wear OS 3",
               "id:0": "android-wear"
             }
           }
@@ -9001,8 +9001,8 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "73a96614a2ddcf586e4c659c436d2360bc25badc",
-              "size": 901929440,
+              "sha1": "42548b2bd1696ad6bd2f01a1cf83ef7a10971932",
+              "size": 759598676,
               "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86-30_r12.zip"
             }
           ],
@@ -9013,11 +9013,11 @@
               }
             }
           },
-          "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
-          "path": "system-images/android-30/android-wear/x86",
+          "path": "system-images/android-30/android-wear-cn/x86",
           "revision": "30-android-wear-x86",
           "revision-details": {
             "major:0": "12"
@@ -9035,7 +9035,7 @@
               "id:0": "android-wear"
             },
             "tag:2": {
-              "display:1": "Wear OS 3",
+              "display:1": "China version of Wear OS 3",
               "id:0": "android-wear"
             }
           }
@@ -9053,7 +9053,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -9102,7 +9102,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -9153,7 +9153,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -9220,7 +9220,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -9287,7 +9287,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -9353,7 +9353,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -9434,7 +9434,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -9515,7 +9515,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -9586,7 +9586,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -9645,7 +9645,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -9696,7 +9696,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -9745,7 +9745,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -9806,7 +9806,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -9873,7 +9873,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -9949,7 +9949,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -10016,7 +10016,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -10077,7 +10077,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -10130,7 +10130,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -10185,7 +10185,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -10234,7 +10234,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -10295,7 +10295,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -10362,7 +10362,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -10438,7 +10438,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -10519,7 +10519,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -10562,9 +10562,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ca95328e871a6ec613fffc410b2e81ca7c7c2c95",
-              "size": 1314179288,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-33_r04.zip"
+              "sha1": "1350f29ead803659be77949886e4cc0fca543ae3",
+              "size": 1311397288,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-33_r05.zip"
             }
           ],
           "dependencies": {
@@ -10580,13 +10580,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
           "revision": "33-android-automotive-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -10615,9 +10615,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "f23487d919389c9c5bf1882c030830de31ed0a21",
-              "size": 1336031457,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-33_r04.zip"
+              "sha1": "4657b6da29ad4273986f3b8fa9b1caac3bb5195f",
+              "size": 1333244962,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-33_r05.zip"
             }
           ],
           "dependencies": {
@@ -10633,13 +10633,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
           "revision": "33-android-automotive-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -10698,7 +10698,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -10757,7 +10757,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -10803,7 +10803,7 @@
             }
           },
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -10847,7 +10847,7 @@
             }
           },
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -10898,7 +10898,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -10947,7 +10947,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -11008,7 +11008,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -11075,7 +11075,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -11144,7 +11144,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -11211,7 +11211,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -11286,7 +11286,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -11335,7 +11335,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -11398,7 +11398,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -11458,7 +11458,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -11498,7 +11498,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -11535,7 +11535,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -11586,7 +11586,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -11635,7 +11635,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -11696,7 +11696,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -11764,7 +11764,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -11834,7 +11834,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -11903,7 +11903,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -11948,9 +11948,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "2c0b4d0ed7aa50d498fb0e31ac500343deb90b7c",
-              "size": 1397481780,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-34-ext9_playstore_r03.zip"
+              "sha1": "ce75a3152c34862f8092e31be13024693564cfa5",
+              "size": 1409602624,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/arm64-v8a-34-ext9_playstore_r04.zip"
             }
           ],
           "dependencies": {
@@ -11966,13 +11966,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
           "revision": "34x-android-automotive-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12001,9 +12001,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ccbfbf77c5b83a6bfb66032e25c1634104c66354",
-              "size": 1436319949,
-              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-34-ext9_playstore_r03.zip"
+              "sha1": "1a52bb3dc6a1b0e7ac19b1f512047df9d0b93c1b",
+              "size": 1451722407,
+              "url": "https://dl.google.com/android/repository/sys-img/android-automotive/x86_64-34-ext9_playstore_r04.zip"
             }
           ],
           "dependencies": {
@@ -12019,13 +12019,13 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
           "revision": "34x-android-automotive-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "5"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12088,7 +12088,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -12137,7 +12137,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -12178,7 +12178,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -12210,7 +12210,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -12256,7 +12256,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -12301,7 +12301,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -12348,7 +12348,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -12406,7 +12406,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -12466,7 +12466,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -12524,7 +12524,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -12584,7 +12584,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-page_size_16kb-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -12645,8 +12645,8 @@
               }
             }
           },
-          "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35-page_size_16kb-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -12700,7 +12700,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -12733,7 +12733,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -12756,6 +12756,106 @@
           }
         }
       },
+      "google_apis": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "5ccebb92efc75d4924fb9f6a1680c2a90b4455d2",
+              "size": 1782795864,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-35-ext15_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "2",
+                "minor:1": "8"
+              }
+            }
+          },
+          "displayName": "Google APIs ARM 64 v8a System Image",
+          "last-available-day": 20237,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-35x-google_apis-arm64-v8a",
+          "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
+          "revision": "35x-google_apis-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:5": "arm64-v8a",
+            "api-level:0": "35x",
+            "base-extension:2": "false",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "15",
+            "tag:3": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:4": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "5e359834781e52fefcccd922a15f04bef5bade76",
+              "size": 1742908646,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-35-ext15_r01.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "30",
+                "micro:2": "2",
+                "minor:1": "8"
+              }
+            }
+          },
+          "displayName": "Google APIs Intel x86_64 Atom System Image",
+          "last-available-day": 20237,
+          "license": "android-sdk-license",
+          "name": "system-image-35x-google_apis-x86_64",
+          "path": "system-images/android-35-ext15/google_apis/x86_64",
+          "revision": "35x-google_apis-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:5": "x86_64",
+            "api-level:0": "35x",
+            "base-extension:2": "false",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "15",
+            "tag:3": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "vendor:4": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
       "google_apis_playstore": {
         "arm64-v8a": {
           "archives": [
@@ -12780,10 +12880,10 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-35-ext14/google_apis_playstore/arm64-v8a",
+          "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
           "revision": "35x-google_apis_playstore-arm64-v8a",
           "revision-details": {
             "major:0": "1"
@@ -12795,7 +12895,7 @@
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:1": "14",
+            "extension-level:1": "15",
             "tag:3": {
               "display:1": "Google Play",
               "id:0": "google_apis_playstore"
@@ -12829,10 +12929,10 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
-          "path": "system-images/android-35-ext14/google_apis_playstore/x86_64",
+          "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
           "revision": "35x-google_apis_playstore-x86_64",
           "revision-details": {
             "major:0": "1"
@@ -12844,7 +12944,7 @@
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:1": "14",
+            "extension-level:1": "15",
             "tag:3": {
               "display:1": "Google Play",
               "id:0": "google_apis_playstore"
@@ -12858,15 +12958,83 @@
       }
     },
     "36": {
+      "android-wear": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "53f3fa2adea692b7eabf698d59fdc34d36ff08e4",
+              "size": 1139080003,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/arm64-v8a-36_signed_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 6.0 - Preview ARM 64 v8a System Image (signed)",
+          "last-available-day": 20237,
+          "license": "android-sdk-license",
+          "name": "system-image-36-android-wear-arm64-v8a",
+          "path": "system-images/signed/android-36/android-wear/arm64-v8a",
+          "revision": "36-android-wear-arm64-v8a",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "arm64-v8a",
+            "api-level:0": "36",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "17",
+            "tag:3": {
+              "display:1": "Wear OS 6.0 - Preview",
+              "id:0": "android-wear"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "7ae6c4e1c614a649f75ccb653769ccd8cdb30e4a",
+              "size": 1116094453,
+              "url": "https://dl.google.com/android/repository/sys-img/android-wear/x86_64-36_signed_r01.zip"
+            }
+          ],
+          "displayName": "Wear OS 6.0 - Preview Intel x86_64 Atom System Image (signed)",
+          "last-available-day": 20237,
+          "license": "android-sdk-license",
+          "name": "system-image-36-android-wear-x86_64",
+          "path": "system-images/signed/android-36/android-wear/x86_64",
+          "revision": "36-android-wear-x86_64",
+          "revision-details": {
+            "major:0": "1"
+          },
+          "type-details": {
+            "abi:4": "x86_64",
+            "api-level:0": "36",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "17",
+            "tag:3": {
+              "display:1": "Wear OS 6.0 - Preview",
+              "id:0": "android-wear"
+            }
+          }
+        }
+      },
       "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
               "arch": "all",
               "os": "all",
-              "sha1": "82c8c75e78c73e80a663472f278e61ae3219ff7e",
-              "size": 1814357571,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-36_r05.zip"
+              "sha1": "d4e36a020d33b1411e14ca1d4dd74d3b908e538f",
+              "size": 1852726191,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-36_r06.zip"
             }
           ],
           "dependencies": {
@@ -12882,13 +13050,13 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
           "revision": "36-google_apis-arm64-v8a",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:5": "arm64-v8a",
@@ -12913,9 +13081,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "069c5654cb549e7ff7c817e7023d0c680a623f8c",
-              "size": 1706610245,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-36_r05.zip"
+              "sha1": "a9b0b4a0488e0c6c380f5485507950f011388511",
+              "size": 1875550742,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-36_r06.zip"
             }
           ],
           "dependencies": {
@@ -12931,13 +13099,13 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
           "revision": "36-google_apis-x86_64",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:5": "x86_64",
@@ -12964,9 +13132,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "1605ca6608e2e83f250c4375e15489ade9169c52",
-              "size": 1835226829,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-36_r05.zip"
+              "sha1": "b4de516b43b508947d04484732351d9a36fee33f",
+              "size": 1874450592,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-36_r06.zip"
             }
           ],
           "dependencies": {
@@ -12982,13 +13150,13 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
           "revision": "36-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:5": "arm64-v8a",
@@ -13013,9 +13181,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "b24c50ec8e211cc116f448b67f49ed482c55bd55",
-              "size": 1741001393,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-36_r05.zip"
+              "sha1": "398e02989fb3c274dd2d99541cf71255de538651",
+              "size": 1912630049,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-36_r06.zip"
             }
           ],
           "dependencies": {
@@ -13031,13 +13199,13 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
           "revision": "36-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:5": "x86_64",
@@ -13064,9 +13232,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "da544188ab47a89f4b3cf6614523cf3cb3440129",
-              "size": 1887754420,
-              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-playstore-ps16k-36_r05.zip"
+              "sha1": "2edacb5f0d7cd63e838b9e313a2b0cd002f29381",
+              "size": 1928649616,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/arm64-v8a-playstore-ps16k-36_r06.zip"
             }
           ],
           "dependencies": {
@@ -13082,13 +13250,13 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-page_size_16kb-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "36-page_size_16kb-arm64-v8a",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -13117,9 +13285,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "d1f4ccf971300511e5f8d606c6d5fabf97647b36",
-              "size": 1738939657,
-              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-playstore-ps16k-36_r05.zip"
+              "sha1": "8ab4c932fce799060be81978ebfe00055303ebee",
+              "size": 1912261645,
+              "url": "https://dl.google.com/android/repository/sys-img/page_size_16kb/x86_64-playstore-ps16k-36_r06.zip"
             }
           ],
           "dependencies": {
@@ -13134,14 +13302,14 @@
               }
             }
           },
-          "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-36-page_size_16kb-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
           "revision": "36-page_size_16kb-x86_64",
           "revision-details": {
-            "major:0": "5"
+            "major:0": "6"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -13192,7 +13360,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-google_apis-arm64-v8a",
           "path": "system-images/android-Baklava/google_apis/arm64-v8a",
@@ -13242,7 +13410,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-google_apis-x86_64",
           "path": "system-images/android-Baklava/google_apis/x86_64",
@@ -13294,7 +13462,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-Baklava/google_apis_playstore/arm64-v8a",
@@ -13344,7 +13512,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-google_apis_playstore-x86_64",
           "path": "system-images/android-Baklava/google_apis_playstore/x86_64",
@@ -13396,7 +13564,7 @@
             }
           },
           "displayName": "Pre-Release 16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20174,
+          "last-available-day": 20237,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-Baklava-page_size_16kb-arm64-v8a",
           "path": "system-images/android-Baklava/google_apis_playstore_ps16k/arm64-v8a",
@@ -13449,8 +13617,8 @@
               }
             }
           },
-          "displayName": "Pre-Release 16 KB Page Size Google Play ARM Intel x86_64 Atom System Image",
-          "last-available-day": 20174,
+          "displayName": "Pre-Release 16 KB Page Size Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 20237,
           "license": "android-sdk-license",
           "name": "system-image-Baklava-page_size_16kb-x86_64",
           "path": "system-images/android-Baklava/google_apis_playstore_ps16k/x86_64",
@@ -13705,19 +13873,36 @@
     },
     "UpsideDownCake": {
       "google_apis": {
+      },
+      "google_apis_playstore": {
+      }
+    },
+    "UpsideDownCakePrivacySandbox": {
+      "google_apis_playstore": {
         "arm64-v8a": {
           "archives": [
             {
-              "os": "all",
-              "sha1": "2335c0cf2c76cb1883a6d6ee38e6fff99989596f",
-              "size": 1549237055,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-UpsideDownCake_r04.zip"
+              "os": "macosx",
+              "sha1": "90ccfc150180d529bc96ddc7d4a32249303ebd7f",
+              "size": 1548724067,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-UpsideDownCakePrivacySandbox_r03-darwin.zip"
+            },
+            {
+              "os": "linux",
+              "sha1": "90ccfc150180d529bc96ddc7d4a32249303ebd7f",
+              "size": 1548724067,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-UpsideDownCakePrivacySandbox_r03-linux.zip"
             }
           ],
           "dependencies": {
             "dependency:0": {
               "element-attributes": {
-                "path": "patcher;v4"
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "32",
+                "micro:2": "8",
+                "minor:1": "1"
               }
             },
             "dependency:1": {
@@ -13731,25 +13916,25 @@
               }
             }
           },
-          "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 19489,
+          "displayName": "Google Play ARM 64 v8a System Image",
+          "last-available-day": 19954,
           "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-UpsideDownCake-google_apis-arm64-v8a",
-          "path": "system-images/android-UpsideDownCake/google_apis/arm64-v8a",
-          "revision": "UpsideDownCake-google_apis-arm64-v8a",
+          "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-arm64-v8a",
+          "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/arm64-v8a",
+          "revision": "UpsideDownCakePrivacySandbox-google_apis_playstore-arm64-v8a",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "3"
           },
           "type-details": {
             "abi:4": "arm64-v8a",
-            "api-level:0": "33",
-            "codename:1": "UpsideDownCake",
+            "api-level:0": "34",
+            "codename:1": "UpsideDownCakePrivacySandbox",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:2": {
-              "display:1": "Google APIs",
-              "id:0": "google_apis"
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
             },
             "vendor:3": {
               "display:1": "Google Inc.",
@@ -13761,15 +13946,20 @@
           "archives": [
             {
               "os": "all",
-              "sha1": "15a514144f57865a84abbd6df8e6897c80bb8b88",
-              "size": 1491492723,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-UpsideDownCake_r04.zip"
+              "sha1": "f9b885d496787374be0c8be23eb7b69594c751a5",
+              "size": 1510877347,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-UpsideDownCakePrivacySandbox_r03.zip"
             }
           ],
           "dependencies": {
             "dependency:0": {
               "element-attributes": {
-                "path": "patcher;v4"
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "32",
+                "micro:2": "8",
+                "minor:1": "1"
               }
             },
             "dependency:1": {
@@ -13783,25 +13973,25 @@
               }
             }
           },
-          "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 19489,
+          "displayName": "Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 19954,
           "license": "android-sdk-preview-license",
-          "name": "system-image-UpsideDownCake-google_apis-x86_64",
-          "path": "system-images/android-UpsideDownCake/google_apis/x86_64",
-          "revision": "UpsideDownCake-google_apis-x86_64",
+          "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-x86_64",
+          "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/x86_64",
+          "revision": "UpsideDownCakePrivacySandbox-google_apis_playstore-x86_64",
           "revision-details": {
-            "major:0": "4"
+            "major:0": "3"
           },
           "type-details": {
             "abi:4": "x86_64",
-            "api-level:0": "33",
-            "codename:1": "UpsideDownCake",
+            "api-level:0": "34",
+            "codename:1": "UpsideDownCakePrivacySandbox",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
             "tag:2": {
-              "display:1": "Google APIs",
-              "id:0": "google_apis"
+              "display:1": "Google Play",
+              "id:0": "google_apis_playstore"
             },
             "vendor:3": {
               "display:1": "Google Inc.",
@@ -13809,246 +13999,10 @@
             }
           }
         }
-      },
-      "google_apis_playstore": {
-        "arm64-v8a": {
-          "archives": [
-            {
-              "os": "macosx",
-              "sha1": "b9f7a7d25450e2385a8334af688ab862fc723dba",
-              "size": 1513459071,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-UpsideDownCake_r04-darwin.zip"
-            },
-            {
-              "os": "linux",
-              "sha1": "b9f7a7d25450e2385a8334af688ab862fc723dba",
-              "size": 1513459071,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-UpsideDownCake_r04-linux.zip"
-            }
-          ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "patcher;v4"
-              }
-            },
-            "dependency:1": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "32",
-                "micro:2": "8",
-                "minor:1": "1"
-              }
-            }
-          },
-          "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19489,
-          "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-UpsideDownCake-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-UpsideDownCake/google_apis_playstore/arm64-v8a",
-          "revision": "UpsideDownCake-google_apis_playstore-arm64-v8a",
-          "revision-details": {
-            "major:0": "4"
-          },
-          "type-details": {
-            "abi:4": "arm64-v8a",
-            "api-level:0": "33",
-            "codename:1": "UpsideDownCake",
-            "element-attributes": {
-              "xsi:type": "ns12:sysImgDetailsType"
-            },
-            "tag:2": {
-              "display:1": "Google Play",
-              "id:0": "google_apis_playstore"
-            },
-            "vendor:3": {
-              "display:1": "Google Inc.",
-              "id:0": "google"
-            }
-          }
-        },
-        "x86_64": {
-          "archives": [
-            {
-              "os": "all",
-              "sha1": "4647cbb1877cca1394b1a4fff52c644e6220d07a",
-              "size": 1464098477,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-UpsideDownCake_r04.zip"
-            }
-          ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "patcher;v4"
-              }
-            },
-            "dependency:1": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "32",
-                "micro:2": "8",
-                "minor:1": "1"
-              }
-            }
-          },
-          "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19489,
-          "license": "android-sdk-preview-license",
-          "name": "system-image-UpsideDownCake-google_apis_playstore-x86_64",
-          "path": "system-images/android-UpsideDownCake/google_apis_playstore/x86_64",
-          "revision": "UpsideDownCake-google_apis_playstore-x86_64",
-          "revision-details": {
-            "major:0": "4"
-          },
-          "type-details": {
-            "abi:4": "x86_64",
-            "api-level:0": "33",
-            "codename:1": "UpsideDownCake",
-            "element-attributes": {
-              "xsi:type": "ns12:sysImgDetailsType"
-            },
-            "tag:2": {
-              "display:1": "Google Play",
-              "id:0": "google_apis_playstore"
-            },
-            "vendor:3": {
-              "display:1": "Google Inc.",
-              "id:0": "google"
-            }
-          }
-        }
-      }
-    },
-    "UpsideDownCakePrivacySandbox": {
-      "google_apis_playstore": {
-        "arm64-v8a": {
-          "archives": [
-            {
-              "os": "macosx",
-              "sha1": "90ccfc150180d529bc96ddc7d4a32249303ebd7f",
-              "size": 1548724067,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-UpsideDownCakePrivacySandbox_r03-darwin.zip"
-            },
-            {
-              "os": "linux",
-              "sha1": "90ccfc150180d529bc96ddc7d4a32249303ebd7f",
-              "size": 1548724067,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-UpsideDownCakePrivacySandbox_r03-linux.zip"
-            }
-          ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "32",
-                "micro:2": "8",
-                "minor:1": "1"
-              }
-            },
-            "dependency:1": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "32",
-                "micro:2": "8",
-                "minor:1": "1"
-              }
-            }
-          },
-          "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 19954,
-          "license": "android-sdk-arm-dbt-license",
-          "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-arm64-v8a",
-          "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/arm64-v8a",
-          "revision": "UpsideDownCakePrivacySandbox-google_apis_playstore-arm64-v8a",
-          "revision-details": {
-            "major:0": "3"
-          },
-          "type-details": {
-            "abi:4": "arm64-v8a",
-            "api-level:0": "34",
-            "codename:1": "UpsideDownCakePrivacySandbox",
-            "element-attributes": {
-              "xsi:type": "ns12:sysImgDetailsType"
-            },
-            "tag:2": {
-              "display:1": "Google Play",
-              "id:0": "google_apis_playstore"
-            },
-            "vendor:3": {
-              "display:1": "Google Inc.",
-              "id:0": "google"
-            }
-          }
-        },
-        "x86_64": {
-          "archives": [
-            {
-              "os": "all",
-              "sha1": "f9b885d496787374be0c8be23eb7b69594c751a5",
-              "size": 1510877347,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-UpsideDownCakePrivacySandbox_r03.zip"
-            }
-          ],
-          "dependencies": {
-            "dependency:0": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "32",
-                "micro:2": "8",
-                "minor:1": "1"
-              }
-            },
-            "dependency:1": {
-              "element-attributes": {
-                "path": "emulator"
-              },
-              "min-revision:0": {
-                "major:0": "32",
-                "micro:2": "8",
-                "minor:1": "1"
-              }
-            }
-          },
-          "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 19954,
-          "license": "android-sdk-preview-license",
-          "name": "system-image-UpsideDownCakePrivacySandbox-google_apis_playstore-x86_64",
-          "path": "system-images/android-UpsideDownCakePrivacySandbox/google_apis_playstore/x86_64",
-          "revision": "UpsideDownCakePrivacySandbox-google_apis_playstore-x86_64",
-          "revision-details": {
-            "major:0": "3"
-          },
-          "type-details": {
-            "abi:4": "x86_64",
-            "api-level:0": "34",
-            "codename:1": "UpsideDownCakePrivacySandbox",
-            "element-attributes": {
-              "xsi:type": "ns12:sysImgDetailsType"
-            },
-            "tag:2": {
-              "display:1": "Google Play",
-              "id:0": "google_apis_playstore"
-            },
-            "vendor:3": {
-              "display:1": "Google Inc.",
-              "id:0": "google"
-            }
-          }
-        }
-      }
-    },
-    "VanillaIceCream": {
-      "google_apis": {
+      }
+    },
+    "VanillaIceCream": {
+      "google_apis": {
         "arm64-v8a": {
           "archives": [
             {
@@ -14272,10 +14226,10 @@
   },
   "latest": {
     "build-tools": "36.0.0",
-    "cmake": "3.31.6",
+    "cmake": "4.0.2",
     "cmdline-tools": "19.0",
-    "emulator": "35.5.8",
-    "ndk": "28.0.13004108",
+    "emulator": "35.6.9",
+    "ndk": "28.1.13356709",
     "ndk-bundle": "22.1.7171670",
     "platform-tools": "35.0.2",
     "platforms": "36",
@@ -14346,7 +14300,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14395,7 +14349,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14444,7 +14398,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14493,7 +14447,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14542,7 +14496,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14591,7 +14545,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14640,7 +14594,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14689,7 +14643,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14738,7 +14692,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -14786,7 +14740,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -14834,7 +14788,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14883,7 +14837,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14932,7 +14886,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14981,7 +14935,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15030,7 +14984,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15079,7 +15033,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -15127,7 +15081,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15176,7 +15130,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -15224,7 +15178,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15273,7 +15227,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -15321,7 +15275,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -15369,7 +15323,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -15417,7 +15371,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -15465,7 +15419,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -15513,7 +15467,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -15561,7 +15515,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -15609,7 +15563,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -15657,7 +15611,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -15705,7 +15659,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -15753,7 +15707,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -15801,7 +15755,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -15849,7 +15803,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -15897,7 +15851,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -15945,7 +15899,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -15993,7 +15947,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -16041,7 +15995,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -16089,7 +16043,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -16137,7 +16091,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -16185,7 +16139,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -16233,7 +16187,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16283,7 +16237,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16333,7 +16287,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -16381,7 +16335,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -16429,7 +16383,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -16477,7 +16431,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -16525,7 +16479,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16575,7 +16529,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16625,7 +16579,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -16675,7 +16629,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -16723,7 +16677,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -16771,7 +16725,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -16819,7 +16773,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -16867,7 +16821,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -16915,7 +16869,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -16963,7 +16917,7 @@
           }
         },
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -17004,7 +16958,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -17045,7 +16999,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -17086,7 +17040,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -17128,7 +17082,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -17169,7 +17123,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -17210,7 +17164,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -17251,7 +17205,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -17292,7 +17246,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -17333,7 +17287,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -17375,7 +17329,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -17417,7 +17371,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -17434,45 +17388,6 @@
           }
         }
       },
-      "34.0.0-rc4": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "61f7cfa64786bffbf6c6c9a3d74d025a07239928",
-            "size": 61206867,
-            "url": "https://dl.google.com/android/repository/build-tools_r34-rc4-linux.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "522431b33cd7fa1407914a8fa66a27bfe1755cbb",
-            "size": 76553187,
-            "url": "https://dl.google.com/android/repository/build-tools_r34-rc4-macosx.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "699f1cb99a8de88b1746ce12302d6c2ddce81186",
-            "size": 58219308,
-            "url": "https://dl.google.com/android/repository/build-tools_r34-rc4-windows.zip"
-          }
-        ],
-        "displayName": "Android SDK Build-Tools 34-rc4",
-        "last-available-day": 19489,
-        "license": "android-sdk-preview-license",
-        "name": "build-tools",
-        "path": "build-tools/34.0.0-rc4",
-        "revision": "34.0.0-rc4",
-        "revision-details": {
-          "major:0": "34",
-          "micro:2": "0",
-          "minor:1": "0",
-          "preview:3": "4"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "35.0.0": {
         "archives": [
           {
@@ -17498,7 +17413,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -17539,7 +17454,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -17581,7 +17496,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -17623,7 +17538,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -17665,7 +17580,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -17707,7 +17622,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -17748,7 +17663,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -17789,7 +17704,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -17831,7 +17746,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -17873,7 +17788,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -17915,7 +17830,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -17966,7 +17881,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -18007,7 +17922,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -18048,7 +17963,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -18089,7 +18004,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -18130,7 +18045,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -18171,7 +18086,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -18212,7 +18127,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -18253,7 +18168,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -18294,7 +18209,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -18335,7 +18250,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -18376,7 +18291,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -18424,7 +18339,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -18439,6 +18354,47 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "4.0.2": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "83295132168f6a41d6461746e1e9844583adac00",
+            "size": 30909648,
+            "url": "https://dl.google.com/android/repository/cmake-4.0.2-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "82f5dfe96433d1085f49697f7f985266ebece998",
+            "size": 43157416,
+            "url": "https://dl.google.com/android/repository/cmake-4.0.2-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "337378ae8fb6b7c88b8c439dbe2714cc17a3ab04",
+            "size": 20621162,
+            "url": "https://dl.google.com/android/repository/cmake-4.0.2-windows.zip"
+          }
+        ],
+        "displayName": "CMake 4.0.2",
+        "last-available-day": 20237,
+        "license": "android-sdk-license",
+        "name": "cmake",
+        "path": "cmake/4.0.2",
+        "revision": "4.0.2",
+        "revision-details": {
+          "major:0": "4",
+          "micro:2": "2",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "cmdline-tools": {
@@ -18467,7 +18423,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -18507,7 +18463,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -18522,44 +18478,6 @@
           }
         }
       },
-      "10.0-rc04": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "fe41906d2ce82df4cde74fe258e0ccdb283de60a",
-            "size": 138718717,
-            "url": "https://dl.google.com/android/repository/commandlinetools-linux-9645777_latest.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "021540982a843ae2c9b4e0a5c2034b29681b4f70",
-            "size": 138718701,
-            "url": "https://dl.google.com/android/repository/commandlinetools-mac-9645777_latest.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "9c3877a2926c1e73af981964b0f4381a6d68fb21",
-            "size": 138694572,
-            "url": "https://dl.google.com/android/repository/commandlinetools-win-9645777_latest.zip"
-          }
-        ],
-        "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19489,
-        "license": "android-sdk-preview-license",
-        "name": "cmdline-tools",
-        "path": "cmdline-tools/10.0-beta04",
-        "revision": "10.0-rc04",
-        "revision-details": {
-          "major:0": "10",
-          "minor:1": "0",
-          "preview:2": "04"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "11.0": {
         "archives": [
           {
@@ -18585,7 +18503,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -18638,44 +18556,6 @@
           }
         }
       },
-      "11.0-rc07": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "c43e4fb8567c4625e8daf4cee0a5490f826a5442",
-            "size": 147822296,
-            "url": "https://dl.google.com/android/repository/commandlinetools-linux-9644228_latest.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "2c97234849128cb75b0691cf652ab098707c610c",
-            "size": 147822280,
-            "url": "https://dl.google.com/android/repository/commandlinetools-mac-9644228_latest.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "2bfc8fad022acce100a5b0583def1ca5bc56eff1",
-            "size": 147798151,
-            "url": "https://dl.google.com/android/repository/commandlinetools-win-9644228_latest.zip"
-          }
-        ],
-        "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 19489,
-        "license": "android-sdk-preview-license",
-        "name": "cmdline-tools",
-        "path": "cmdline-tools/11.0-alpha07",
-        "revision": "11.0-rc07",
-        "revision-details": {
-          "major:0": "11",
-          "minor:1": "0",
-          "preview:2": "07"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "12.0": {
         "archives": [
           {
@@ -18701,7 +18581,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -18779,7 +18659,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -18819,7 +18699,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -18860,7 +18740,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -18901,7 +18781,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -18941,7 +18821,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -18982,7 +18862,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -19022,7 +18902,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -19062,7 +18942,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -19103,7 +18983,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -19144,7 +19024,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -19184,7 +19064,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -19224,7 +19104,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -19264,7 +19144,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -19304,7 +19184,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -19344,7 +19224,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -19384,7 +19264,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -19424,7 +19304,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -19441,96 +19321,6 @@
       }
     },
     "emulator": {
-      "31.3.10": {
-        "archives": [
-          {
-            "os": "macosx",
-            "sha1": "4a35a2702f9138653cd1b67d04e01ffa65fb37bc",
-            "size": 347308456,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-8807927.zip"
-          },
-          {
-            "os": "linux",
-            "sha1": "43df6ed553b89e1553d588251526aae8f79da214",
-            "size": 293822881,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-8807927.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "52f8bfa4a09074e607d393302fe8a627846a18e9",
-            "size": 380246403,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-8807927.zip"
-          }
-        ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
-        "displayName": "Android Emulator",
-        "last-available-day": 19469,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "31.3.10",
-        "revision-details": {
-          "major:0": "31",
-          "micro:2": "10",
-          "minor:1": "3"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "31.3.14": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "b5ab96ebffc6ea6816a5b0e9474859463b21ab78",
-            "size": 293826836,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-9322596.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "632eba430f67abeddcf15ceb0a872b25fdbb7e62",
-            "size": 381130167,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-9322596.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "00e8685beffbe19f803cd5d698fbe6406b5ee6f3",
-            "size": 347313356,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-9322596.zip"
-          }
-        ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
-        "displayName": "Android Emulator",
-        "last-available-day": 19469,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "31.3.14",
-        "revision-details": {
-          "major:0": "31",
-          "micro:2": "14",
-          "minor:1": "3"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "32.1.10": {
         "archives": [
           {
@@ -19560,142 +19350,14 @@
           }
         },
         "displayName": "Android Emulator",
-        "last-available-day": 19579,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "32.1.10",
-        "revision-details": {
-          "major:0": "32",
-          "micro:2": "10",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "32.1.12": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "556fb884d6e72b597bf5c1fa959f59744994fb68",
-            "size": 270165820,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-9751036.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "0ee17dd9b4410d38dc2f6a6227e899d6910b2c55",
-            "size": 332999329,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-9751036.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "d37d6e301f36d8f0797ca96a3fd6b8ee5f8d46ae",
-            "size": 307219070,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-9751036.zip"
-          }
-        ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
-        "displayName": "Android Emulator",
-        "last-available-day": 19489,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "32.1.12",
-        "revision-details": {
-          "major:0": "32",
-          "micro:2": "12",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "32.1.14": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "04bab7711660fc9891fd5dec347a9f533a87af1a",
-            "size": 270178945,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-10330179.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "f039bd816f82cda85ee4a2e14497bd00a1998867",
-            "size": 333010879,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-10330179.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "3db11e3541bfced7dbaadc976a13045fd7e1bbcc",
-            "size": 309337702,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-10330179.zip"
-          }
-        ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
-        "displayName": "Android Emulator",
-        "last-available-day": 19579,
-        "license": "android-sdk-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "32.1.14",
-        "revision-details": {
-          "major:0": "32",
-          "micro:2": "14",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "32.1.15": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "b78f4d2c22d6aa5ca83d26ccb68cbf885a273888",
-            "size": 270191252,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-10696886.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "90bd9f6de3473fe54c779cda87b67a4f381a1ed5",
-            "size": 333020049,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-10696886.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "5e53ac67e346cc9b575e2d8cbeac836456218f96",
-            "size": 309355067,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-10696886.zip"
-          }
-        ],
-        "displayName": "Android Emulator",
-        "last-available-day": 19666,
+        "last-available-day": 19579,
         "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
-        "revision": "32.1.15",
+        "revision": "32.1.10",
         "revision-details": {
           "major:0": "32",
-          "micro:2": "15",
+          "micro:2": "10",
           "minor:1": "1"
         },
         "type-details": {
@@ -19704,25 +19366,25 @@
           }
         }
       },
-      "32.1.8": {
+      "32.1.14": {
         "archives": [
-          {
-            "os": "macosx",
-            "sha1": "13cadd038b401fdfa04e4af153a7f696ccd422cc",
-            "size": 309314692,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-9310560.zip"
-          },
           {
             "os": "linux",
-            "sha1": "7d82689a73aacdd56684d7134dc88cc3537fb911",
-            "size": 270158359,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-9310560.zip"
+            "sha1": "04bab7711660fc9891fd5dec347a9f533a87af1a",
+            "size": 270178945,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-10330179.zip"
           },
           {
             "os": "windows",
-            "sha1": "8324aeb3bd74a214978252c51574b40cdb56b4ba",
-            "size": 333001267,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-9310560.zip"
+            "sha1": "f039bd816f82cda85ee4a2e14497bd00a1998867",
+            "size": 333010879,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-10330179.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "3db11e3541bfced7dbaadc976a13045fd7e1bbcc",
+            "size": 309337702,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-10330179.zip"
           }
         ],
         "dependencies": {
@@ -19733,14 +19395,14 @@
           }
         },
         "displayName": "Android Emulator",
-        "last-available-day": 19469,
-        "license": "android-sdk-preview-license",
+        "last-available-day": 19579,
+        "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
-        "revision": "32.1.8",
+        "revision": "32.1.14",
         "revision-details": {
           "major:0": "32",
-          "micro:2": "8",
+          "micro:2": "14",
           "minor:1": "1"
         },
         "type-details": {
@@ -19749,43 +19411,36 @@
           }
         }
       },
-      "33.1.10": {
+      "32.1.15": {
         "archives": [
-          {
-            "os": "macosx",
-            "sha1": "f38b9ec7e9c9ff3b8c4022e7f9baa1d6622634a0",
-            "size": 325272345,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-10078095.zip"
-          },
           {
             "os": "linux",
-            "sha1": "e97f77ce116ff8fb13bd8f89a2097cc4ab1dbc67",
-            "size": 180494623,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-10078095.zip"
+            "sha1": "b78f4d2c22d6aa5ca83d26ccb68cbf885a273888",
+            "size": 270191252,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-10696886.zip"
           },
           {
             "os": "windows",
-            "sha1": "8738b20ee568c4e6a84b66b1fa848517db646c47",
-            "size": 354011689,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-10078095.zip"
+            "sha1": "90bd9f6de3473fe54c779cda87b67a4f381a1ed5",
+            "size": 333020049,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-10696886.zip"
+          },
+          {
+            "os": "macosx",
+            "sha1": "5e53ac67e346cc9b575e2d8cbeac836456218f96",
+            "size": 309355067,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-10696886.zip"
           }
         ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
         "displayName": "Android Emulator",
-        "last-available-day": 19489,
-        "license": "android-sdk-preview-license",
+        "last-available-day": 19666,
+        "license": "android-sdk-license",
         "name": "emulator",
         "path": "emulator",
-        "revision": "33.1.10",
+        "revision": "32.1.15",
         "revision-details": {
-          "major:0": "33",
-          "micro:2": "10",
+          "major:0": "32",
+          "micro:2": "15",
           "minor:1": "1"
         },
         "type-details": {
@@ -19877,96 +19532,6 @@
           }
         }
       },
-      "33.1.4": {
-        "archives": [
-          {
-            "os": "macosx",
-            "sha1": "33be82356a352b79b742154f7c71f6f13455f27b",
-            "size": 345831055,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-9936625.zip"
-          },
-          {
-            "os": "linux",
-            "sha1": "cfa28a326b6328e2f3a068ac3030a075471d9df0",
-            "size": 260288819,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-9936625.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "0aab97a7b84853c8f8c7618191dc23416e2a7a4b",
-            "size": 373623936,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-9936625.zip"
-          }
-        ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
-        "displayName": "Android Emulator",
-        "last-available-day": 19469,
-        "license": "android-sdk-preview-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "33.1.4",
-        "revision-details": {
-          "major:0": "33",
-          "micro:2": "4",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "33.1.6": {
-        "archives": [
-          {
-            "os": "macosx",
-            "sha1": "a31338f160fc5fa7973946d34a0d0ce1a2c0759a",
-            "size": 332134756,
-            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-10047184.zip"
-          },
-          {
-            "os": "linux",
-            "sha1": "9f5c71277f52837d4fb43f72c80103bdf81c0569",
-            "size": 254562719,
-            "url": "https://dl.google.com/android/repository/emulator-linux_x64-10047184.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "11ba13425c6fcd275f5e1aa95923f736dd2bcb64",
-            "size": 361497029,
-            "url": "https://dl.google.com/android/repository/emulator-windows_x64-10047184.zip"
-          }
-        ],
-        "dependencies": {
-          "dependency:0": {
-            "element-attributes": {
-              "path": "patcher;v4"
-            }
-          }
-        },
-        "displayName": "Android Emulator",
-        "last-available-day": 19489,
-        "license": "android-sdk-preview-license",
-        "name": "emulator",
-        "path": "emulator",
-        "revision": "33.1.6",
-        "revision-details": {
-          "major:0": "33",
-          "micro:2": "6",
-          "minor:1": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "34.1.19": {
         "archives": [
           {
@@ -20501,6 +20066,54 @@
           }
         }
       },
+      "35.5.10": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "0f7336a0477654cfbe5593f1888d9c2b1bdf30e0",
+            "size": 301181039,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-13402964.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "5339e2be893ee74e352b3dde3d0700deda380a7d",
+            "size": 394068912,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13402964.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "4b607dfa4797de2356bf54f4c6caaef3b8bf187d",
+            "size": 312167479,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13402964.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "5523c285900e345adad65b1bd50daba101d692d0",
+            "size": 423391334,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13402964.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20237,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.5.10",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "10",
+          "minor:1": "5"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "35.5.2": {
         "archives": [
           {
@@ -20692,6 +20305,102 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "35.6.9": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "66a9c575d3bcc2098e0eba68fcf8b2c87d0eb241",
+            "size": 319085855,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-13473012.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "a9d670e765fc573c99273de7eb768a5256dea883",
+            "size": 394682677,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13473012.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "569e708aa89eb4d3d5787d97764215690f31b46b",
+            "size": 312519726,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13473012.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "2288e8aa9b9db7943093435875052f9c1cda7817",
+            "size": 440020709,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13473012.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20237,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "35.6.9",
+        "revision-details": {
+          "major:0": "35",
+          "micro:2": "9",
+          "minor:1": "6"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "36.1.2": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "74a1c093bea491f3ecbd80a027bc28dd7c184688",
+            "size": 324772288,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-13544801.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "802bbec21bbbe151440690f65fdb24b33005ef2a",
+            "size": 402124565,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-13544801.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "26087d0d3b70cc196c2317d24d71b02b699fc3d8",
+            "size": 319759472,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-13544801.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "8f7a97fb9d23e2c7f670bd2b03ea61215f43b25d",
+            "size": 446247044,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-13544801.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20237,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "36.1.2",
+        "revision-details": {
+          "major:0": "36",
+          "micro:2": "2",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "extras": {
@@ -20817,7 +20526,7 @@
           }
         },
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -20879,7 +20588,7 @@
           }
         },
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -20941,7 +20650,7 @@
           }
         },
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -21003,7 +20712,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21066,7 +20775,7 @@
           }
         },
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -21128,7 +20837,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21192,7 +20901,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -21256,7 +20965,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -21318,7 +21027,7 @@
           }
         },
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -21366,7 +21075,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -21415,7 +21124,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -21463,7 +21172,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -21519,7 +21228,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -21575,7 +21284,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -21630,7 +21339,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -21686,7 +21395,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -21741,7 +21450,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -21796,7 +21505,7 @@
           }
         },
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -21851,7 +21560,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -21907,7 +21616,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -21962,7 +21671,7 @@
           }
         },
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -22017,7 +21726,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -22073,7 +21782,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -22129,7 +21838,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -22185,7 +21894,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -22234,7 +21943,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -22283,7 +21992,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -22332,7 +22041,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -22380,7 +22089,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -22428,7 +22137,7 @@
           }
         },
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -22476,7 +22185,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -22525,7 +22234,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -22574,7 +22283,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -22623,7 +22332,7 @@
           }
         },
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -22671,7 +22380,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -22720,7 +22429,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -22769,7 +22478,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -22818,7 +22527,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -22867,7 +22576,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -22915,7 +22624,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -22963,7 +22672,7 @@
           }
         },
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -23011,7 +22720,7 @@
           }
         },
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -23053,7 +22762,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -23095,7 +22804,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -23136,7 +22845,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -23177,7 +22886,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -23218,7 +22927,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -23259,7 +22968,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -23301,7 +23010,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -23343,7 +23052,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -23384,7 +23093,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -23425,7 +23134,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -23466,7 +23175,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -23508,7 +23217,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -23550,7 +23259,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -23592,7 +23301,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -23608,6 +23317,47 @@
           }
         }
       },
+      "28.1.13356709": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "f574d3165405bd59ffc5edaadac02689075a729f",
+            "size": 722264879,
+            "url": "https://dl.google.com/android/repository/android-ndk-r28b-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "6dec1444aceeadd46cf5e1438c28bcc521fc6668",
+            "size": 949590256,
+            "url": "https://dl.google.com/android/repository/android-ndk-r28b-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "c7d82072807fcabbd6ee356476761d8729307185",
+            "size": 748117965,
+            "url": "https://dl.google.com/android/repository/android-ndk-r28b-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 28.1.13356709",
+        "last-available-day": 20237,
+        "license": "android-sdk-license",
+        "name": "ndk",
+        "path": "ndk/28.1.13356709",
+        "revision": "28.1.13356709",
+        "revision-details": {
+          "major:0": "28",
+          "micro:2": "13356709",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "29.0.13113456-rc1": {
         "archives": [
           {
@@ -23633,7 +23383,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -23698,7 +23448,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23760,7 +23510,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23822,7 +23572,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -23884,7 +23634,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -23947,7 +23697,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24009,7 +23759,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -24073,7 +23823,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -24137,7 +23887,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24199,7 +23949,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24247,7 +23997,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24296,7 +24046,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24344,7 +24094,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24400,7 +24150,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24456,7 +24206,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24511,7 +24261,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24567,7 +24317,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24622,7 +24372,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24677,7 +24427,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24732,7 +24482,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24788,7 +24538,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24843,7 +24593,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24898,7 +24648,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -24954,7 +24704,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25010,7 +24760,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25066,7 +24816,7 @@
           }
         },
         "displayName": "NDK",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -25111,82 +24861,6 @@
       }
     },
     "platform-tools": {
-      "33.0.3": {
-        "archives": [
-          {
-            "os": "macosx",
-            "sha1": "250da3216e4c93ccd2612dcec0b64c2668354b09",
-            "size": 12767128,
-            "url": "https://dl.google.com/android/repository/platform-tools_r33.0.3-darwin.zip"
-          },
-          {
-            "os": "linux",
-            "sha1": "deb43a0f9eaccd16a47937367ef3b53db3db8d10",
-            "size": 7505569,
-            "url": "https://dl.google.com/android/repository/platform-tools_r33.0.3-linux.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "6028a80149c0ccde2db22d69e7fe84a352d852a2",
-            "size": 5642796,
-            "url": "https://dl.google.com/android/repository/platform-tools_r33.0.3-windows.zip"
-          }
-        ],
-        "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 19469,
-        "license": "android-sdk-license",
-        "name": "platform-tools",
-        "path": "platform-tools",
-        "revision": "33.0.3",
-        "revision-details": {
-          "major:0": "33",
-          "micro:2": "3",
-          "minor:1": "0"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
-      "34.0.1": {
-        "archives": [
-          {
-            "os": "macosx",
-            "sha1": "40f24dc4f2baf911ccb2a53c14bfb69fb8088c57",
-            "size": 11215880,
-            "url": "https://dl.google.com/android/repository/platform-tools_r34.0.1-darwin.zip"
-          },
-          {
-            "os": "linux",
-            "sha1": "7e8f205a0cfe574ffecb6ec41e6496f5328211fd",
-            "size": 6336109,
-            "url": "https://dl.google.com/android/repository/platform-tools_r34.0.1-linux.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "3806f15fddb6ffc5ce38efe78df1708be666a9f4",
-            "size": 6079357,
-            "url": "https://dl.google.com/android/repository/platform-tools_r34.0.1-windows.zip"
-          }
-        ],
-        "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 19489,
-        "license": "android-sdk-license",
-        "name": "platform-tools",
-        "path": "platform-tools",
-        "revision": "34.0.1",
-        "revision-details": {
-          "major:0": "34",
-          "micro:2": "1",
-          "minor:1": "0"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "34.0.4": {
         "archives": [
           {
@@ -25326,7 +25000,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -25341,6 +25015,47 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "36.0.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "ddb0cd76d952d9a1f4c8a32e4ec0e73d7a8bebb8",
+            "size": 7904253,
+            "url": "https://dl.google.com/android/repository/platform-tools_r36.0.0-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "48ebbd2fc67d894d7fd7b21679a7c8eb3fed9b28",
+            "size": 14186209,
+            "url": "https://dl.google.com/android/repository/platform-tools_r36.0.0-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "342b69dcbab46c9d3b802d7e21b95a91c8c9b3ff",
+            "size": 7138793,
+            "url": "https://dl.google.com/android/repository/platform-tools_r36.0.0-win.zip"
+          }
+        ],
+        "displayName": "Android SDK Platform-Tools",
+        "last-available-day": 20237,
+        "license": "android-sdk-preview-license",
+        "name": "platform-tools",
+        "path": "platform-tools",
+        "revision": "36.0.0",
+        "revision-details": {
+          "major:0": "36",
+          "micro:2": "0",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "platforms": {
@@ -25355,7 +25070,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -25394,7 +25109,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -25433,7 +25148,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -25472,7 +25187,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -25511,7 +25226,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -25550,7 +25265,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -25589,7 +25304,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -25628,7 +25343,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -25667,7 +25382,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -25706,7 +25421,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -25759,7 +25474,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -25799,7 +25514,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -25838,7 +25553,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -25877,7 +25592,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -25916,7 +25631,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -25955,7 +25670,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -25994,7 +25709,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -26033,7 +25748,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -26072,7 +25787,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -26111,7 +25826,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -26150,7 +25865,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -26203,7 +25918,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26243,7 +25958,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -26282,7 +25997,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -26321,7 +26036,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -26360,7 +26075,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -26400,7 +26115,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -26435,7 +26150,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26481,7 +26196,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -26514,7 +26229,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -26551,11 +26266,11 @@
             "url": "https://dl.google.com/android/repository/platform-35-ext14_r01.zip"
           }
         ],
-        "displayName": "Android SDK Platform 35-ext14",
-        "last-available-day": 20174,
+        "displayName": "Android SDK Platform 35-ext15",
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
-        "path": "platforms/android-35-ext14",
+        "path": "platforms/android-35-ext15",
         "revision": "35x",
         "revision-details": {
           "major:0": "1"
@@ -26566,7 +26281,7 @@
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
-          "extension-level:1": "14",
+          "extension-level:1": "15",
           "layoutlib:3": {
             "element-attributes": {
               "api": "15"
@@ -26579,19 +26294,19 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "feed7041652a3744582bb233506013969dbadb46",
-            "size": 65749783,
-            "url": "https://dl.google.com/android/repository/platform-36_r01.zip"
+            "sha1": "2c1a80dd4d9f7d0e6dd336ec603d9b5c55a6f576",
+            "size": 65878410,
+            "url": "https://dl.google.com/android/repository/platform-36_r02.zip"
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
         "revision": "36",
         "revision-details": {
-          "major:0": "1"
+          "major:0": "2"
         },
         "type-details": {
           "api-level:0": "36",
@@ -26632,7 +26347,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26686,7 +26401,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26740,7 +26455,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -26780,7 +26495,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -26819,7 +26534,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -26858,7 +26573,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -26897,7 +26612,7 @@
           }
         ],
         "displayName": "Android SDK Platform Baklava",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-Baklava",
@@ -26962,7 +26677,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -27055,42 +26770,6 @@
       }
     },
     "skiaparser": {
-      "1": {
-        "archives": [
-          {
-            "os": "linux",
-            "sha1": "72be6f7630b28e02449a8bbadff7589688f3c3d6",
-            "size": 7014665,
-            "url": "https://dl.google.com/android/repository/skiaparser-8339467-linux.zip"
-          },
-          {
-            "os": "macosx",
-            "sha1": "53c688b0d2458bcead273791745fb27efa3b58ce",
-            "size": 17231541,
-            "url": "https://dl.google.com/android/repository/skiaparser-8339467-mac.zip"
-          },
-          {
-            "os": "windows",
-            "sha1": "8d08dc7c56531092f1704a24b3457bd0455a4be1",
-            "size": 10174177,
-            "url": "https://dl.google.com/android/repository/skiaparser-8339467-win.zip"
-          }
-        ],
-        "displayName": "Layout Inspector image server for API 31 and T",
-        "last-available-day": 19469,
-        "license": "android-sdk-license",
-        "name": "skiaparser",
-        "path": "skiaparser/3",
-        "revision": "1",
-        "revision-details": {
-          "major:0": "1"
-        },
-        "type-details": {
-          "element-attributes": {
-            "xsi:type": "ns5:genericDetailsType"
-          }
-        }
-      },
       "3": {
         "archives": [
           {
@@ -27116,7 +26795,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -27237,7 +26916,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -27283,7 +26962,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -27310,7 +26989,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -27340,7 +27019,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -27369,7 +27048,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -27398,7 +27077,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -27427,7 +27106,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -27456,7 +27135,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -27485,7 +27164,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -27514,7 +27193,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -27543,7 +27222,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -27572,7 +27251,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -27601,7 +27280,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -27630,7 +27309,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -27659,7 +27338,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -27688,7 +27367,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -27717,7 +27396,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -27746,7 +27425,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -27775,7 +27454,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -27804,7 +27483,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -27833,7 +27512,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -27862,7 +27541,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -27892,7 +27571,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -27922,7 +27601,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -27946,13 +27625,13 @@
           {
             "arch": "all",
             "os": "all",
-            "sha1": "57b6cbc3acff91f6b1bc56f4083c9446052a9851",
-            "size": 51345538,
+            "sha1": "cbd2cf0e67abf996c4ad6cf6955c3a781d75852a",
+            "size": 51654722,
             "url": "https://dl.google.com/android/repository/source-36_r01.zip"
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -28019,7 +27698,7 @@
           }
         },
         "displayName": "Android SDK Tools",
-        "last-available-day": 20174,
+        "last-available-day": 20237,
         "license": "android-sdk-license",
         "name": "tools",
         "obsolete": "true",
