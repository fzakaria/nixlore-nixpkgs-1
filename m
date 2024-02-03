From: "MrKoberman" <MrKoberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird fails to launch in unstable branch
Date: Sat, 03 Feb 2024 19:31:12 +0000
Message-ID: <281827.c1925436496@nixpkgs.nixlore.dev>
In-Reply-To: <281827@nixpkgs.nixlore.dev>
References: <281827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281827#issuecomment-1925436496
X-GitHub-Login: MrKoberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried both unstable and 23.11 channel, the bug happens using both channels.
It works with `thunderbird-unwrapped` but the issue there is the pkg is not found as an app, which for my sanity I need.
The same issue is also happening for me on `betterbird` and `thunderbird-bin`.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2, NixOS, 23.11 (Tapir), 23.11.3684.f4a8d6d5324c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
