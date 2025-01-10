From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockstarlang: init at 2.0.30
Date: Fri, 10 Jan 2025 21:37:45 +0000
Message-ID: <372755.c2584328573@nixpkgs.nixlore.dev>
In-Reply-To: <372755@nixpkgs.nixlore.dev>
References: <372755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372755#issuecomment-2584328573
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to build it from source https://github.com/pinage404/nixpkgs/compare/rockstar...pinage404:nixpkgs:rockstar_built_from_source

The build fails with this message

```sh
nix build -L .#rockstarlang
```

```txt
rockstar> Running phase: unpackPhase
rockstar> unpacking source archive /nix/store/v22zb3wr1a1pzzcmp586v9d3yzakn76w-source
rockstar> source root is source
rockstar> Running phase: patchPhase
rockstar> Running phase: configureNuget
rockstar> ln: failed to create symbolic link '/build/nuget.NEFIcX/fallback/microsoft.net.illink.tasks/9.0.0': File exists
```
