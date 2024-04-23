From: "risingpresage" <risingpresage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Commands Segfault when Updating Nixpkgs Input in a Flake.
Date: Tue, 23 Apr 2024 04:29:56 +0000
Message-ID: <305640.c2071386529@nixpkgs.nixlore.dev>
In-Reply-To: <305640@nixpkgs.nixlore.dev>
References: <305640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305640#issuecomment-2071386529
X-GitHub-Login: risingpresage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too sure if this influences anything but here was my response from nix-info when I ran it: 

- system: `0`
 - host os: `Linux 6.8.6-lqx2, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `0`
 - nixpkgs: `not found`
 
 in the VM I built from the flake I provided. I don't know whether or not to consider it but the `nixpkgs: not found` seems odd.
