From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] skytemple: 1.6.5 -> 1.8.3
Date: Wed, 09 Oct 2024 13:40:51 +0000
Message-ID: <343467.rc1793551722@nixpkgs.nixlore.dev>
In-Reply-To: <343467.patch.5d125adb76a2@nixpkgs.nixlore.dev>
References: <343467@nixpkgs.nixlore.dev> <343467.patch.5d125adb76a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343467#discussion_r1793551722
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/skytemple/default.nix b/pkgs/applications/misc/skytemple/default.nix

Can you also remove `gbulb` from dependencies, which is [no longer needed](https://github.com/SkyTemple/skytemple/commit/c3035679386baeb1e5c2fc0ed1d9c54797e22b68) with this bump, and `gbulb` will [no longer build](https://github.com/beeware/gbulb/commit/bd925dcf43a5384ad4ed03d13fc34743eb4a744d) when GNOME 47 lands (https://hydra.nixos.org/build/274565679).

/cc #333911
