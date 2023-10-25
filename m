From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Split `nix.enable` enable daemon vs enable settings
Date: Wed, 25 Oct 2023 00:03:08 +0000
Message-ID: <263250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263250
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like for NixOS to manage my `/etc/nix/nix.conf` file without also enabling the Nix daemon. I guess this is a little weird, but it should be possible, right?

Thanks to @roberth's work, there are now separate modules for these two tasks; they just share the `nix.enable` option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263250
