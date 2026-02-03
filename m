From: "wjkoh" <wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Tue, 03 Feb 2026 14:55:17 +0000
Message-ID: <294088.c3841824316@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-3841824316
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Nix environment—specifically the devshell build—is hanging on aarch64-darwin after running `nix flake update` today. I am using the unstable channel, and the issue seems to stem from dotnet-sdk. In my configuration, dotnet-sdk is a dependency of pre-commit. Below is the log output:

```
[1/0/18 built] building dotnet-stage0-vmr-8.0.23 (unpackPhase): unpacking source archive /nix/store/dxjsrrmccpbmkcfi4rpa91f9blkk9r9v-v8.0.123.tar.gzdirenv: ([/nix/store/91q05bqw755yg3whqg1vhqi1v6glaxl3-direnv-2.37.1/bin/direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
[1/0/18 built] building dotnet-stage0-vmr-8.0.23 (buildPhase):       SOURCE_BUILT_SDK_DIR_ARCADE=/nix/var/nix/builds/nix-77730-55609578/dotnet-8.0.123/prereqs/packages/restor...
```
