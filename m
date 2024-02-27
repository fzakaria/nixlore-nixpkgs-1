From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Tue, 27 Feb 2024 14:59:06 +0000
Message-ID: <290731.c1966742676@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1966742676
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it two days ago, and it worked fine for now. The only problem was that some directories are unavailable (like `/etc/nixos`).

 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 23.11 (Tapir), 23.11.4575.526d051b128b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
