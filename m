From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:20:53 +0000
Message-ID: <362278.c2549259819@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549259819
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's necessary since it has already released and we only actually put it into practice in 25.02.
> Unless if we also backport the documentation changes, then I think we should.

I think we'd better backport the documentation changes and the release-notes if the functionality is there.  There's a new warning here that people will see if they follow the old docs.
