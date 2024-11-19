From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: scipy (test timeout)
Date: Tue, 19 Nov 2024 08:01:05 +0000
Message-ID: <357169.c2484968032@nixpkgs.nixlore.dev>
In-Reply-To: <357169@nixpkgs.nixlore.dev>
References: <357169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357169#issuecomment-2484968032
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.20241109.fd66cd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-21.05-21.05.1268.21b696caf39"`
 - channels(me): `"nixos-21.05-21.05.1268.21b696caf39"`
 - nixpkgs: `/home/\<username>/nixpkgs

Though it should only depend on the performance of the system, not on any of the above.
