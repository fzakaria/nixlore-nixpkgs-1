From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature request: be able to specify cockpit extensions in `services.cockpit.packages`
Date: Mon, 19 May 2025 12:18:13 +0000
Message-ID: <408699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408699
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be useful if we could do something like this:
```nix
  services.cockpit = {
    enable = true;
    port = 9090;
    openFirewall = true;
    packages = with pkgs; [
      cockpit-files
    ];
  };
```
this would be so that you would be able to declaratively install cockpit extensions, and also so that they can be installed globally instead of in each user's `~/.local/share/cockpit` directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408699
