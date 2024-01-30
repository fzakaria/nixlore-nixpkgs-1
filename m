From: "koppor" <koppor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Budgie: default font
Date: Tue, 30 Jan 2024 08:05:02 +0000
Message-ID: <284955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284955
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled budgie:

    services.xserver.desktopManager.budgie.enable = true;

I opened Budgie Desktop Settings.

![image](https://github.com/NixOS/nixpkgs/assets/1366654/5140cc2a-ee73-46f5-a6a9-c2bc6460a101)

The font is "None", which is wrong. I expect a font be set.

I am on a (neraly) freshly installed NixOS.

---

It would be nice if a "Reset to default" button would be there (or some NixOS "magic" for configuring Budgie), but I did not found anything at https://wiki.nixos.org/wiki/Budgie_Desktop.

Default fonts are listed at https://www.reddit.com/r/SolusProject/comments/ux89rm/default_budgie_font_settings/.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284955
