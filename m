From: "hanckmann" <hanckmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-web: forced location of appData
Date: Sat, 08 Feb 2025 18:28:52 +0000
Message-ID: <380421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380421
X-GitHub-Login: hanckmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To improve reproducability of my system, I want to store service/application data to my data disk (versus my OS disk).

I usually update the path to dataDir. However, the dataDir for calibre-web is force to be a subfolder of `/var/lib`.

This is documented in the settings
```
Name: services.calibre-web.dataDir
Description: The directory below /var/lib where Calibre-Web stores its data.
```
This severely limits the adjustability of the application. I propose the default value of this variable to be `/var/lib/calibre-web` and to allow an absolute path to any folder as an alternative.

Maintainer: [Pavel Borzenkov](https://github.com/pborzenkov) <[pavel@borzenkov.net](mailto:pavel@borzenkov.net)>
@pborzenkov

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380421
