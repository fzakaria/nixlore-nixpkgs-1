From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma-Browser-Integration Vivaldi not working
Date: Mon, 01 Jan 2024 18:20:26 +0000
Message-ID: <278111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278111
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the error ```Failed to connect to the native host.
Make sure the 'plasma-browser-integration' package is installed correctly and that you are running Plasma 5.13 or later.``` whenever I click the icon for the extension.

It seems to work partially. On my phone, I can skip through videos, but I cannot change the volume.

![image](https://github.com/NixOS/nixpkgs/assets/31186364/72ff0367-c824-4a32-9526-f539e01679d6)

I am using Plasma desktop and have the libforqt5 version installed as a system package.

I'm not sure if this is some setup I did, but it's been like this for a while. I also tried removing all of my Vivaldi files and starting from scratch and the same issue is present regardless if Vivaldi is a fresh install or not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278111
