From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 28 Jun 2024 16:17:55 +0000
Message-ID: <319853.c2197258675@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2197258675
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely this must be impossible. Here's the output of `nix-info -m`:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.0, NixOS, 24.11 (Vicuña), 24.11.20240609.72277f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`

Is this a bug in Nix, or something stale in my /nix/store? Cleaning that now. I also tried to remote-build this derivation, and it seems to error out too. Maybe the problem is in the evaluation? Maybe I hit a bug in Nix itself?
