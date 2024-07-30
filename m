From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow using `buildDotnetModule` without pulling in ICU
Date: Tue, 30 Jul 2024 06:38:05 +0000
Message-ID: <301775.c2257579773@nixpkgs.nixlore.dev>
In-Reply-To: <301775@nixpkgs.nixlore.dev>
References: <301775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301775#issuecomment-2257579773
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link rot'd, but it's this:
https://github.com/NixOS/nixpkgs/blob/3f2ba17d1749d0bcff50f5582da81236167e5da7/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L190-L192

The NuGet dependencies derivation seems to be in scope—can that be used to determine whether `<InvariantGlobalization/>` is set?
