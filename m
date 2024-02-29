From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Thu, 29 Feb 2024 13:58:12 +0000
Message-ID: <292115.c1971202482@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-1971202482
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the current state of this PR on my NixOS setup with nixpkgs on nixos-unstable. Appending to `/etc/wireplumber/wireplumber.conf` via `extraConfig.wireplumber` works, adding a lua config to `/etc/wireplumber/main.lua.d/` via `extraLuaConfig.main` works, and so does adding a lua script to `/etc/wireplumber/scripts/` via `extraScripts`.
I've also tested that wireplumber picks up `log.level = 4` in `wireplumber.conf` configured with the `extraConfig` option (see example for the option).
