From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Wed, 18 Sep 2024 00:01:40 +0000
Message-ID: <342670.c2357225456@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2357225456
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I don't like about nuget lockfiles is how they don't work if you have per-rid dependencies. I don't know if this got fixed, but last time I used lockfiles, `dotnet restore` generated one lockfile on windows and a significantly different one on Linux, and if you tried to use windows' on Linux (or vice versa) it'd error out (don't have a Mac so didn't test on it but I'm pretty sure the same issue would arise).

I don't know the utility of something like this given the really small usage of lockfiles in .NET.
