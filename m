From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Castopod setup script fails
Date: Tue, 14 Jan 2025 10:57:00 +0000
Message-ID: <340034.c2589607795@nixpkgs.nixlore.dev>
In-Reply-To: <340034@nixpkgs.nixlore.dev>
References: <340034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340034#issuecomment-2589607795
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug persists in 24.11 as well:

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.713149.a78c63a08431`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11-small"`
 - channels(jboy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
