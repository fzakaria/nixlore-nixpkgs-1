From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:16:59 +0000
Message-ID: <362278.c2549248822@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549248822
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we put the release notes in 24.11 if we're going to backport it there?

~I don't think it's necessary since it has already released and we only actually put it into practice in 25.02.
Unless if we also backport the documentation changes, then I think we should.~
Yeah, that would be a good idea.
I'm not sure if I should do so in this PR or on the backport PR only.

> I think it's important to backport this to allow easier backporting of package updates.

Yeah, I was planning to do so already.
