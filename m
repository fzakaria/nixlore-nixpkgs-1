From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:23:00 +0000
Message-ID: <362278.c2549267963@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549267963
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we'd better backport the documentation changes and the release-notes if the functionality is there.

Fair, I'll move the changes from the 25.05 changelog to the 24.11 one.

> There's a new warning here that people will see if they follow the old docs.

I actually removed the warning because of `combine-deps.nix` in the SDK source build. I didn't want to open that can of worms in this PR as I'm way too out of my depth in it.
