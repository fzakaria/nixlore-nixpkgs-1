From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corectrl fails to build
Date: Fri, 15 Dec 2023 09:14:23 +0000
Message-ID: <274374.c1857536548@nixpkgs.nixlore.dev>
In-Reply-To: <274374@nixpkgs.nixlore.dev>
References: <274374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274374#issuecomment-1857536548
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds on 80b93fa3e8650079b6d3fb375fa18d751ae1e435

````
nix-build -A corectrl
/nix/store/1b9ziywci9i4bqhg8zknz7d6g8c7lwqy-corectrl-1.3.8
[kirillvr@osaka:~/nixpkgs]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05.20231214.139442e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kirillvr): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
