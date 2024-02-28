From: "iivvaannxx" <iivvaannxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Wed, 28 Feb 2024 23:07:29 +0000
Message-ID: <290731.c1970068703@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1970068703
X-GitHub-Login: iivvaannxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone can help me? When trying to install it I get this:
```
error: Package ‘warp-terminal-0.2023.12.05.08.02.stable_00’ in /nix/store/1gpgihsi21bni03hy6i5ccw9lfrhnbqi-source/pkgs/by-name/wa/warp-terminal/package.nix:29 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-darwin"
           "i686-darwin"
           "aarch64-darwin"
           "armv7a-darwin"
         ]
```
I don't know why it's detecting `x86_64-unknown-linux-gnu`, if i run `nix-shell -p nix-info --run "nix-info -m"` I get:
```
- system: `"x86_64-linux"`
- host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.20240225.5bf1cad`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
