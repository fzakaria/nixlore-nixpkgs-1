From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package jetbrains.idea-community installs wrong version
Date: Sat, 20 Jan 2024 23:26:40 +0000
Message-ID: <281648.c1902389578@nixpkgs.nixlore.dev>
In-Reply-To: <281648@nixpkgs.nixlore.dev>
References: <281648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281648#issuecomment-1902389578
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cornerman try

```
nix-shell -p  jetbrains.idea-community -I nixpkgs=https://github.com/nixos/nixpkgs/archive/nixpkgs-unstable.tar.gz
this path will be fetched (360.78 MiB download, 1644.39 MiB unpacked):
  /nix/store/gq5ygqf5rafaaxm9jz511s0h3may4mgf-idea-community-2023.3.2
copying path '/nix/store/gq5ygqf5rafaaxm9jz511s0h3may4mgf-idea-community-2023.3.2' from 'https://cache.nixos.org'..

```
