From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youki: features "systemd" is required for use as a runtime for docker
Date: Tue, 12 Nov 2024 21:51:35 +0000
Message-ID: <355531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355531
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion:

https://github.com/NixOS/nixpkgs/blob/76612b17c0ce71689921ca12d9ffdc9c23ce40b2/pkgs/by-name/yo/youki/package.nix#L44-L47

 ```nix
cargoBuildFlags = [
   "-p" 
   "youki" 
   "--features" "systemd"
 ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355531
