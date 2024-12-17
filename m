From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:33:43 +0000
Message-ID: <362278.c2549291970@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549291970
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it depends on if we consider it deprecated in 24.11 too?
> 
> Since that version is fairly fresh, I'm fine with that. But it feels unusual to deprecate things on an already released stable.

Yes, that would indeed be something to consider. Deprecating things on a release that is already out is a big no-no afaik.
Although, considering it doesn't fail anything nor prevents anyone from doing anything, I think it *should* be fine as there's no "real harm" being done.

> My preference would be to backport the JSON compatibility, but not the warnings. Non-issue if the warning's already removed.

Yeah, my worry is whether leaving the 24.11 and master branches different might not cause any issues with conflicts or something similar.
I don't know exactly how things flow between them, if it's only master -> release-24.11 or if there's some merges from release-24.11 to master sometimes.

> Documentation could be backported, but the deprecation notice staying in the 25.0s release notes seems reasonable to me.

If the documentation is backported, I'd say we should move the release notes back as well, as they mention the support for JSON files.
