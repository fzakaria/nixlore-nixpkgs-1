From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 17:43:52 +0000
Message-ID: <331150.c2332306511@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332306511
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made a wild guess and just removed --no-build flag from [dotnet publish command](https://github.com/NixOS/nixpkgs/blob/0400761fcc25c4cc9755d45aa5e67163b5b09aae/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh#L58) . And it worked!

Wow, that's amazing!

@corngood @GGG-KILLER would it be an acceptable (temporary?) solution to add an argument to buildDotnetModule that allows toggling the `--no-build` flag?

I assume it is there to avoid redundant work as we've already done a build using `dotnet build` in an earlier phase?

> I guess we need to open an issue in Avalonia repo and ask guys for help/clarification on how to deal with that.

Are you able to take the lead with that? No pressure, you've already been very helpful!

I'm in way over my head here; I've never even used dotnet other than maintaining this package...
