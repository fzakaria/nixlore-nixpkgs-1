From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests/incus: migrate test suite to runTestOn modules
Date: Sun, 02 Nov 2025 14:34:31 +0000
Message-ID: <401937.rc2484844145@nixpkgs.nixlore.dev>
In-Reply-To: <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev> <401937.patch.2c84737d3a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937#discussion_r2484844145
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
> @@ -12,32 +12,40 @@ let
> [...]
> -  container = incusRunTest { instance.container = true; };
> -
> -  lvm = incusRunTest { storage.lvm = true; };
> -
> -  openvswitch = incusRunTest { network.ovs = true; };
> +  # lvm = incusRunTest { storage.lvm = true; };
> +  #
> +  # openvswitch = incusRunTest { network.ovs = true; };

?
