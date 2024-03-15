From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut 24.02.29 from unstable cannot start
Date: Fri, 15 Mar 2024 15:37:25 +0000
Message-ID: <296172.c1999927332@nixpkgs.nixlore.dev>
In-Reply-To: <296172@nixpkgs.nixlore.dev>
References: <296172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296172#issuecomment-1999927332
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce it for now, my system is

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.81, NixOS, 23.11 (Tapir), 23.11.20240314.878ef7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/kvdq6h9sw9aj2s19hrzfscky2i8w2qnv-source`

Do you have anything qt related installed in your profile? Maybe there is even interaction with qt applications installed system-wide, if their version is different from 6.6.2.

I guess we have to backport this shotcut/mlt version to nixos-23.11 to avoid this.
