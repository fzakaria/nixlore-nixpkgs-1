From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Sat, 22 Mar 2025 15:20:33 +0000
Message-ID: <389756.c2745317961@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2745317961
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also brought me some headaches in #389208, which had merge conflicts that I'm currently trying to resolve.


> separate the update and plugin addition logic, so we're not forced to update the existing plugins on every plugin addition. This in my opinion, would be a more solid solution

I also second that.

> or when plugins are updated, we'd need to backport the latest version of IDE's so that compatibility is maintained, however I don't think this should be the case

I worked on backporting the IDE releases for the last month, because I think the latest versions should also be available on the stable release branch. Why do you think backporting IDE updates should not be the case?
