From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter develop always hard on nixos , help please
Date: Wed, 21 Feb 2024 05:00:05 +0000
Message-ID: <290354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290354
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flutter assets will be downloaded from https://storage.flutter-io.cn. Make sure you trust this source!
Launching lib/main.dart on Linux in debug mode...
/nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/include/glib-2.0/glib/gmacros.h:40:10: fatal error: 'stddef.h' file not found
/nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/include/glib-2.0/glib/gmacros.h:40:10: fatal error: 'stddef.h' file not found
/nix/store/2cmlvrk52m9xs4saln8ahcgd2a36vwdn-glib-2.78.4-dev/include/glib-2.0/glib/gmacros.h:40:10: fatal error: 'stddef.h' file not found
Building Linux application...                                           
Error: Build process failed

this is my nix file:  https://pastebin.com/XsSHK8Zw   
this is log: https://pastebin.com/kp0AnVMr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290354
