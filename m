From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Tue, 16 Jan 2024 19:58:19 +0000
Message-ID: <278969.rc1453954248@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452512821@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452512821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1453954248
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

`options.xxxxxxx.cdi.settings = mkOption { type = (pkgs.formats.toml { }).type; /* ... */ }` I guess, and `etc."cdi/nvidia.yaml" = pkgs.formats.toml.generate config.xcxxxx.cdi.settings`

My main motivation is to avoid any weird nvidia stuff doing mutable operations on boot
