From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dotnetCorePackages.sdk_8_0` missing file/does not work with vscode c# devkit
Date: Mon, 23 Sep 2024 11:29:30 +0000
Message-ID: <338447.c2367938943@nixpkgs.nixlore.dev>
In-Reply-To: <338447@nixpkgs.nixlore.dev>
References: <338447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338447#issuecomment-2367938943
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
┌─ build-support/dotnet/dotnetenv  
└─> pwd
/home/nixos/Data/consoleapp/.direnv/flake-inputs/s6d8irfyp66lvy9kapbfp2ass36c8lfl-source/pkgs/build-support/dotnet/dotnetenv

┌─ build-support/dotnet/dotnetenv  
└─> tree
.
├── build-solution.nix
├── default.nix
├── Wrapper
│   ├── Wrapper
│   │   ├── Properties
│   │   │   └── AssemblyInfo.cs
│   │   ├── Wrapper.cs.in
│   │   └── Wrapper.csproj.in
│   └── Wrapper.sln
└── wrapper.nix

4 directories, 7 files
```

It seems to me like something is going wrong in [wrapper.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/dotnet/dotnetenv/wrapper.nix). I'm not familiar with (any of) this myself, though..

@kuznero @mdarocha , could one of you please look into this?
