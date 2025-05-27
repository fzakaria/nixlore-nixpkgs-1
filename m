From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: Maestral keeps autostarting even after being removed from config
Date: Tue, 27 May 2025 08:25:53 +0000
Message-ID: <411328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411328
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the latest NixOS 24.11 and Gnome.

I did the following:

1. Removed the following packages from my configuration: `maestral` & `maestral-gui`
2. Run `sudo nixos-rebuild boot`
3. Rebooted my system
4. Run `sudo nix-collect-garbage -d`
5. Run `sudo nixos-rebuild switch`
6. Rebooted my system again

I noticed that maestral is still being started, I see the tray icon, and the daemon is also still running, very weird:

![Image](https://github.com/user-attachments/assets/1aef352b-6833-408b-bd1f-a928d062349f)
![Image](https://github.com/user-attachments/assets/0198702b-93e5-4d5d-89ad-5196d24bdc7a)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411328
