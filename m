From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:39:12 +0000
Message-ID: <362278.c2549302713@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549302713
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since that version is fairly fresh, I'm fine with that. But it feels unusual to deprecate things on an already released stable.

I don't think it does any harm to announce deprecation as early and as widely as possible.  It's not breaking or removing anything.  It's just a plan.

I think we should aim to have evaluation warnings for deprecation in 25.05, and then remove the functionality no earlier than 25.11.
