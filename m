From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Wed, 20 Nov 2024 20:50:35 +0000
Message-ID: <357643.c2489518187@nixpkgs.nixlore.dev>
In-Reply-To: <357643@nixpkgs.nixlore.dev>
References: <357643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357643#issuecomment-2489518187
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. On `nixos-unstable-small` flake

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241107.85f7e66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(vilsol): `""`
 - channels(root): `"nixos-23.11, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/gg86rfp39vc7chqsszk32q7995hz4943-source`
