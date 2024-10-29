From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin: 10.9.11 -> 10.10.0
Date: Tue, 29 Oct 2024 05:02:56 +0000
Message-ID: <351966.c2443219403@nixpkgs.nixlore.dev>
In-Reply-To: <351966@nixpkgs.nixlore.dev>
References: <351966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351966#issuecomment-2443219403
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it's getting stuck at "Installing dependencies", I've been waiting 35 minutes lol
```shell
jellyfin-web> building '/nix/store/ssvd3blgnnf6ylpxvcf6j0ikzk41lyjd-jellyfin-web-10.10.0.drv'
jellyfin-web> Running phase: unpackPhase
jellyfin-web> unpacking source archive /nix/store/08bnd5lxc4x8rh08261ra49krcl31a50-source
jellyfin-web> source root is source
jellyfin-web> Running phase: patchPhase
jellyfin-web> Executing npmConfigHook
jellyfin-web> Configuring npm
jellyfin-web> Validating consistency between /build/source/package-lock.json and /nix/store/8sdn3lpmpwzh4gpixi0g5rinwqy6ls7q-jellyfin-web-10.10.0-npm-deps/package-lock.json
jellyfin-web> Fixing lockfile
Installing dependencies
```

EDIT: It's now hung for approx ~8 hours :(
