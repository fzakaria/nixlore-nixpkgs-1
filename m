From: "bluesangel" <bluesangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfstudio2022 builds ok but does not run - Java error messages
Date: Sun, 22 Oct 2023 06:16:51 +0000
Message-ID: <262470.c1774006664@nixpkgs.nixlore.dev>
In-Reply-To: <262470@nixpkgs.nixlore.dev>
References: <262470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262470#issuecomment-1774006664
X-GitHub-Login: bluesangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nix-info --run "nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.6-300.fc39.x86_64, Fedora Linux, 39.20231019.n.0 (Silverblue), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
