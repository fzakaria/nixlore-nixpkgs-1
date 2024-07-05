From: "angela-dang-src" <angela-dang-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages`fails to build
Date: Fri, 05 Jul 2024 01:22:05 +0000
Message-ID: <324654.c2209839884@nixpkgs.nixlore.dev>
In-Reply-To: <324654@nixpkgs.nixlore.dev>
References: <324654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324654#issuecomment-2209839884
X-GitHub-Login: angela-dang-src
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same issue as discussed in #324004.

A minimal example to reproduce this bug is: `nix-shell -p 'julia_19.withPackages [ "StanSample" ]' --show-trace`

In my case, I am running:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11pre646099.00d80d13810d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(user): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
