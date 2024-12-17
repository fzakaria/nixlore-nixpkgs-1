From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Tue, 17 Dec 2024 18:28:08 +0000
Message-ID: <363497.c2549280139@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2549280139
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not against adding nuget.org, but I think we'd have to hard-code it. Currently, if a package has no nuget.config we init one with `dotnet new nugetconfig`, which _does_ contain nuget.org. We'd need to also add the source if there's an existing config.

Doesn't the SDK combine the `nuget.config` in the project directory with configs in the home dir?
Couldn't we set up a home dir with the output of `dotnet new nugetconfig` and then have the SDK auto-merge them?
