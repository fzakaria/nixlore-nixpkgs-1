From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvd: 0.2.3 -> 0.2.4, switch source repository to Sourcehut
Date: Mon, 30 Sep 2024 10:14:09 +0000
Message-ID: <345403.c2382703083@nixpkgs.nixlore.dev>
In-Reply-To: <345403@nixpkgs.nixlore.dev>
References: <345403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345403#issuecomment-2382703083
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right and the links are relevant, thanks.

But I'm also starting to believe that we shouldn't block PRs for such details, especially when the CI is green, just like this is the case here.

I think we should emit a warning to the PR author asking to split the commit next time, but I don't think we should block it.

So, if you're OK with it, would it be OK to merge this PR as-is?
