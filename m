From: "BaconCondensate" <BaconCondensate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Mon, 27 May 2024 18:45:12 +0000
Message-ID: <295107.c2133930469@nixpkgs.nixlore.dev>
In-Reply-To: <295107@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#issuecomment-2133930469
X-GitHub-Login: BaconCondensate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix/flake noob here, idk if this is the correct place to ask.  But how do you build this with monado?
doing `nix shell github:nixos/nixpkgs/pull/295107/head#basalt-monado` and then 
`basalt_vio --show-gui 1 --dataset-path MGO09_short_1_updown --dataset-type euroc --cam-calib /nix/store/m07mkqr8br9qpp3gcx75yk27i50m7xi2-basalt-monado-release-673cc5c6/share/basalt/msdmi_calib.json --config-path /nix/store/m07mkqr8br9qpp3gcx75yk27i50m7xi2-basalt-monado-release-673cc5c6/share/basalt/msdmi_config.json `

seemed to work for testing, but getting it to work with monado (eg. `monado-cli slambatch MGO09_short_1_updown/`) failed and resulted in `No SLAM system built.`
