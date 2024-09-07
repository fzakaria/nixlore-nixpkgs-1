From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 15:58:50 +0000
Message-ID: <331150.c2335683209@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335683209
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood #339953 being merged should mean I can drop the `--no-build` stuff?

I can add patches from https://github.com/AvaloniaUI/Avalonia/pull/16835 to [`fetch-nupkg/overrides.nix`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix) instead, right?
