From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sonarr
Date: Sat, 30 Nov 2024 23:35:27 +0000
Message-ID: <360592.c2509477717@nixpkgs.nixlore.dev>
In-Reply-To: <360592@nixpkgs.nixlore.dev>
References: <360592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360592#issuecomment-2509477717
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/so/sonarr/package.nix

`
  dotnet-sdk = dotnetCorePackages.sdk_6_0;
  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;`
  
  Are the offending values
