From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 14:40:10 +0000
Message-ID: <296134.c2039970587@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2039970587
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess your point is valid when you run `nuget-to-nix` from within a dotnet solution folder with `nuget.config` which has never worked for me due to some conflict in sdk versioning (I can't remember exactly, but I think dotnet version referenced in the nuget-to-nix was different from the global.json inside the folder).

I believe this is the wrong fix for the wrong problem then, the correct solution in this case would be to patch `global.json` to have the correct version instead of inventing a whole new solution to manually pass the `nuget.config`
