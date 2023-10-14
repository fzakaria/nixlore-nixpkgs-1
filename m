From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop not using wayland when available
Date: Sat, 14 Oct 2023 18:22:03 +0000
Message-ID: <261101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261101
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `signal-desktop` is started without args it runs under `Xwayland`, starting with the magic flags `--enable-features=UseOzonePlatform --ozone-platform=wayland` will prevent this.

Is there a way for it to determine the presence of a wayland session automatically?

https://github.com/NixOS/nixpkgs/blob/5e4c2ada4fcd54b99d56d7bd62f384511a7e2593/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix#L116

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261101
