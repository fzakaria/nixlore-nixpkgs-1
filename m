From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Fri, 13 Feb 2026 17:40:40 +0000
Message-ID: <326335.c3898464719@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3898464719
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we're down to 3 packages still on .NET 6
 
- `pkgs/games/openra/engines/release/default.nix` - uses `sdk_6_0-bin`
  - https://github.com/NixOS/nixpkgs/pull/490249
- `pkgs/development/python-modules/pythonnet/default.nix` - uses `dotnet-sdk_6`
  - ~Prerequisite: https://github.com/NixOS/nixpkgs/pull/490215~
  - #486605 
- `pkgs/by-name/ts/tshock/package.nix` - uses `dotnet-sdk_6` and `dotnet-runtime_6`
  - https://github.com/NixOS/nixpkgs/pull/490237
