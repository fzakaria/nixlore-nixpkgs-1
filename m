From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.configobj: 5.0.8 -> 5.0.9
Date: Sun, 29 Sep 2024 05:41:31 +0000
Message-ID: <343520.c2381116785@nixpkgs.nixlore.dev>
In-Reply-To: <343520@nixpkgs.nixlore.dev>
References: <343520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343520#issuecomment-2381116785
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343520` at 3265cead run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 4 packages marked as broken and skipped:

- cloud-init
- databricks-sql-cli
- pyCA
- variety

  :x: 14 packages failed to build:

- certbot <https://gist.github.com/natsukium/9aae8306d18539b1a1bf5acc1d2905f1> (python312Packages.certbot)
- python311Packages.certbot <https://gist.github.com/natsukium/e63d61242a7f959adfa51b0af95037bc>
- python311Packages.certbot-dns-cloudflare
- python311Packages.certbot-dns-google
- python311Packages.certbot-dns-inwx
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-rfc2136
- python311Packages.certbot-dns-route53
- python312Packages.certbot-dns-cloudflare
- python312Packages.certbot-dns-google
- python312Packages.certbot-dns-inwx
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-rfc2136
- python312Packages.certbot-dns-route53

  :white_check_mark: 53 packages built:

- azure-cli-extensions.rdbms-connect
- breezy (python312Packages.breezy)
- cabal2nix
- devpi-client
- dvc (python312Packages.dvc)
- dvc-with-remotes
- haskellPackages.cabal2nix-unstable
- iredis
- khal
- khard
- lbdb
- litecli
- luarocks-packages-updater
- mopidy-iris
- mopidy-mopify
- mycli
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- pgcli (python312Packages.pgcli)
- pubs
- pysolfc
- python311Packages.apptools
- python311Packages.breezy
- python311Packages.check-manifest
- python311Packages.cli-helpers
- python311Packages.configobj
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-hdfs
- python311Packages.dvclive
- python311Packages.envisage
- python311Packages.mayavi
- python311Packages.multiscale-spatial-image
- python311Packages.pgcli
- python311Packages.pgspecial
- python311Packages.west
- python311Packages.xarray-datatree
- python312Packages.apptools
- python312Packages.check-manifest
- python312Packages.cli-helpers
- python312Packages.configobj
- python312Packages.dvc-gdrive
- python312Packages.dvc-hdfs
- python312Packages.dvclive
- python312Packages.envisage
- python312Packages.mayavi
- python312Packages.multiscale-spatial-image
- python312Packages.pgspecial
- python312Packages.west
- python312Packages.xarray-datatree
- silver-platter
- vcstool
