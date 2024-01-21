From: "Bortechino" <Bortechino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome openweather extension does not work with Gnome 45 version
Date: Sun, 21 Jan 2024 16:47:38 +0000
Message-ID: <282642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282642
X-GitHub-Login: Bortechino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gnome openweather extension is not compatible with Gnome 45 version



### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p gnomeExtensions.openweather
2. ...
3. ...



### Additional context
Additional information: The extension maintainer does not work with the project
https://gitlab.com/skrewball/openweather

The extension can be replaced with the fork
OpenWeather Refined 
https://extensions.gnome.org/extension/6655/openweather/
https://github.com/penguin-teal/gnome-openweather

### Notify maintainers

@piegames

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282642
