From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request, add missing dataDir option to service prowlarr in nixos
Date: Thu, 07 Dec 2023 21:46:12 +0000
Message-ID: <272772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272772
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Enhancement request
Add dataDir option to service prowlarr.
The services sonarr, readarr and radarr supports a dataDir option in nixos but prowlarr doesnt which makes it inconsistent compared to the other services.


Links to those services, notice that they all except prowlarr support a dataDir option

https://github.com/NixOS/nixpkgs/blob/6cb8f045bf95959cde8845ac3bd24a9ef21b3333/nixos/modules/services/misc/sonarr.nix

https://github.com/NixOS/nixpkgs/blob/6cb8f045bf95959cde8845ac3bd24a9ef21b3333/nixos/modules/services/misc/radarr.nix

https://github.com/NixOS/nixpkgs/blob/6cb8f045bf95959cde8845ac3bd24a9ef21b3333/nixos/modules/services/misc/readarr.nix

https://github.com/NixOS/nixpkgs/blame/6cb8f045bf95959cde8845ac3bd24a9ef21b3333/nixos/modules/services/misc/prowlarr.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272772
