From: "Mojken" <Mojken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorrent-nox: missing meta.mainProgram
Date: Tue, 25 Jun 2024 16:44:40 +0000
Message-ID: <322456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322456
X-GitHub-Login: Mojken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*No bug so skipping the steps-to-reproduce stuff and all that. It works as it is, but throws a warning.*

Needed for things like lib.getExe, which is a common pattern in systemd services - something very reasonable to assume people would want for a package like this.

https://github.com/NixOS/nixpkgs/blob/e4509b3a560c87a8d4cb6f9992b8915abf9e36d8/pkgs/applications/networking/p2p/qbittorrent/default.nix#L92-L99

Suggested fix:
`mainProgram = "qbittorrent-nox";`


@Anton-Latukha  @kashw2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322456
