From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.peertube.configureNginx reverse proxies peertube *only* on ipv4
Date: Sun, 06 Apr 2025 16:48:23 +0000
Message-ID: <396596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396596
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nixos option `services.peertube.configureNginx` reverse proxies peertube *only* on ipv4 so you can't set `services.peertube.settings.listen.hostname = "::1";` if you want to get rid of all unnescessary ipv4

see e.g. https://github.com/NixOS/nixpkgs/blob/42a1c966be226125b48c384171c44c651c236c22/nixos/modules/services/web-apps/peertube.nix#L565

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396596
