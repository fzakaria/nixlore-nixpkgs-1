From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Tue, 12 Nov 2024 12:57:58 +0000
Message-ID: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/355959 have been merged we can finally get this going.

This PR makes the service only start with "wayland-session@Hyprland.target". This needs a UWSM configured setup.

Finally closes https://github.com/NixOS/nixpkgs/issues/347651

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [x] Tested, as applicable:
  - With my own configuration

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355416
base-commit: ebada934ba4fd393f8dd89e8fc3a32a95e83c098
