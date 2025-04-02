From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jackett: Options for ServerConfig.json
Date: Wed, 02 Apr 2025 12:29:47 +0000
Message-ID: <395463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395463
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the options for `services.jackett` is limited to what the Jackett executable accepts as arguments. But would it be possible to include more options like api key, admin password, indexers, so that the configuration becomes more declarative?

Jackett stores the `ServerConfig.json` at `/var/lib/jackket/.config/Jackett/` and it would be nice to be able to set these options through the NixOS Module. This could work together with something like sops-nix to set secrets like the api key, password etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395463
