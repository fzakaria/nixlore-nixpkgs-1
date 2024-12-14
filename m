From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nuget-to-nix` fails only via `fetch-deps` on certain .NET project
Date: Sat, 14 Dec 2024 09:12:52 +0000
Message-ID: <363497.c2543017628@nixpkgs.nixlore.dev>
In-Reply-To: <363497@nixpkgs.nixlore.dev>
References: <363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363497#issuecomment-2543017628
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue seems to be that they lack the nuget.org repo in their `nuget.config` so it isn't using the nuget.org repo.
Probably an issue in our setup (as by default that should be there unless there's a `<clear/>` at the start).
