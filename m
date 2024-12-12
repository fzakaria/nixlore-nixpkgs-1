From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Thu, 12 Dec 2024 02:59:56 +0000
Message-ID: <362278.c2537687847@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2537687847
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure what you mean by that but this would make working on supporting JSON easier to as you wouldn't have to rebease the treewide all the time. You implemented this in a backwards-compatible fashion which should allow doing that.

After this has been thoroughly reviewed and landed, the actual tree-wide could be merged after about 5 min when CI has passed because it's trivial once we have determined that the migration script is good.
