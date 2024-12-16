From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Mon, 16 Dec 2024 14:48:54 +0000
Message-ID: <363497.c2545826677@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2545826677
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  Probably an issue in our setup (as by default that should be there unless there's a <clear/> at the start).
>
> This was done intentionally, under the assumption that a project shouldn't depend on the sources in the user's config.

This is an assumption that is guaranteed by the SDK and works in pretty much every CI system though, I don't think it's good design if we're the only different ones.
If possible we should at least have a default file with the nuget.org repo if we don't want to have impurities from the user's home dir.
