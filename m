From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: basedmypy: hangs on build
Date: Thu, 04 Sep 2025 14:46:44 +0000
Message-ID: <401867.c3254084992@nixpkgs.nixlore.dev>
In-Reply-To: <401867@nixpkgs.nixlore.dev>
References: <401867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401867#issuecomment-3254084992
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this same behavior with python3.13-mypy-1.15.0 on nix-darwin.  Stuck in the (pytestCheckPhase).  Makes it to 98% and then hangs.

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ibws0zkigqq72l9269vx70isbcg5r0hp-source`
