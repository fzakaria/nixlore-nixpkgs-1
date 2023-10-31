From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: OpenSUSE patched KDE Firefox
Date: Tue, 31 Oct 2023 01:36:17 +0000
Message-ID: <264491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264491
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Firefox is a GTK based browser, and does utilize usually the GTK file dialog, also within a KDE session. 

OpenSUSE has developed a patch that allows Firefox to be compatible with KDE tools. 

So that can we use the native KDE file dialog and other goodies: 
https://github.com/openSUSE/firefox-maintenance/blob/master/mozilla-kde.patch

The global appmenu widget is also possible to use thanks to that patch, although that seems currently broken as far as I am aware. 🙂 

(There are also other patches in this repository, who might be useful.)

**Metadata**

* homepage URL: 
* source URL: https://github.com/openSUSE/firefox-maintenance/blob/master/mozilla-kde.patch
* license: mpl2
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264491
