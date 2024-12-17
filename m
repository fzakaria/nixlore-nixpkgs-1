From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:30:18 +0000
Message-ID: <362278.c2549283986@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549283986
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we'd better backport the documentation changes and the release-notes if the functionality is there. There's a new warning here that people will see if they follow the old docs.

I guess it depends on if we consider it deprecated in 24.11 too?

Since that version is fairly fresh, I'm fine with that. But it feels unusual to deprecate things on an already released stable.

My preference would be to backport the JSON compatibility, but not the warnings. Non-issue if the warning's already removed.

Documentation could be backported, but the deprecation notice staying in the 25.0s release notes seems reasonable to me.

:thinking:
