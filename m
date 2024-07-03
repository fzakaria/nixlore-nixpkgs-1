From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] _7zz: replace fetchurl with fetchzip for stabler hashes
Date: Wed, 03 Jul 2024 14:26:45 +0000
Message-ID: <324339.c2206286619@nixpkgs.nixlore.dev>
In-Reply-To: <324339@nixpkgs.nixlore.dev>
References: <324339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324339#issuecomment-2206286619
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `nixpkgs-review` doesn't work here
```
       > warning: collision between `/nix/store/985d8hfiw5h48i0dihh4p57kdbhaxbib-pixelfed-0.12.1/webpack.mix.js' and `/nix/store/2y2jxbqcvp1zdpxm2k6x1iss0bw422gq-librenms-23.9.1/webpack.mix.js'
       > warning: collision between dangling symlink `/nix/store/985d8hfiw5h48i0dihh4p57kdbhaxbib-pixelfed-0.12.1/.env' and dangling symlink `/nix/store/zbz9gzirmi6f9bz5aidmw80l8mj11f0a-bookstack/.env'
       > warning: collision between dangling symlink `/nix/store/985d8hfiw5h48i0dihh4p57kdbhaxbib-pixelfed-0.12.1/storage' and dangling symlink `/nix/store/zbz9gzirmi6f9bz5aidmw80l8mj11f0a-bookstack/storage'
       > error: not a directory: `/nix/store/985d8hfiw5h48i0dihh4p57kdbhaxbib-pixelfed-0.12.1/bootstrap'
       For full logs, run 'nix log /nix/store/cyb4rs2svqk361461qbh0s8xhc09ix7z-env.drv'.
```
