From: "boborbt" <boborbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml fails to build on hydra aarch64-darwin
Date: Thu, 31 Oct 2024 21:59:02 +0000
Message-ID: <350394.c2450880689@nixpkgs.nixlore.dev>
In-Reply-To: <350394@nixpkgs.nixlore.dev>
References: <350394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350394#issuecomment-2450880689
X-GitHub-Login: boborbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on my macos machine... any hint about how to fix it?

Here is the output of: `nix-shell -p nix-info --run "nix-info -m"`

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
