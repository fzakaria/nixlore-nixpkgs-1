From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Thu, 10 Oct 2024 12:35:13 +0000
Message-ID: <330685.c2404970154@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2404970154
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue persist for `boot.kernelPackages = pkgs.linuxPackages_latest;`

```
$ nix-info --markdown
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.05 (Uakari), 24.05.5562.1bfbbbe5bbf8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
*Edit:*
Kernel 6.6.43 with the patch shared [above](#issuecomment-2259307241) by @yves-tutti resolved the problem for me. Thanks
