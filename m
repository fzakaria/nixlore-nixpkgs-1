From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question / Request: rofimoji as rofi mode
Date: Sun, 30 Mar 2025 13:44:31 +0000
Message-ID: <394618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394618
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to add rofimoji as a rofi mode, but couldn't figure out how
Is it that it's not packaged to be a mode or was I doing something wrong?

Home manager
```
programs.rofi = {
  enable = true;
  package = pkgs.rofi-wayland;
  plugins = with pkgs; [ rofimoji ];
}
```

If it's not packaged to be a mode, would it be possible to update the package to do so?
Thank you


@justinlovinger

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394618
