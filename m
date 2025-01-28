From: "powpingdone" <powpingdone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Build failure on unstable aarch64-linux (pkgsCross)
Date: Tue, 28 Jan 2025 16:58:20 +0000
Message-ID: <373777.c2619566485@nixpkgs.nixlore.dev>
In-Reply-To: <373777@nixpkgs.nixlore.dev>
References: <373777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373777#issuecomment-2619566485
X-GitHub-Login: powpingdone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now a different build failure:
```
Finished npmBuildHook
buildPhase completed in 2 minutes 19 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/store/igmvmwnkgn8drdl7k08dkdmafswsmf4n-stdenv-linux/setup: line 1729: pushd: apps/desktop/dist/linux-arm64-unpacked: No such file or directory
```
