From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vrcx: Build from source
Date: Sun, 27 Apr 2025 14:17:13 +0000
Message-ID: <402174.c2833481296@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174#issuecomment-2833481296
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I try to run this it fails with this error:
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-402174]$ /nix/store/rzglk34gqnygsj8pvzbyi7bd3zkfpjl0-vrcx-2025.03.01/bin/vrcx 
> VRCX
> Please install .NET 9.0 Runtime "dotnet-runtime-9.0" to run VRCX.
> ```
@NyCodeGHG I think you need .NET in your PATH, but I could probably build with `selfContainedBuild = true` and patch out that check.
