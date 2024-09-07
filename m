From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Sat, 07 Sep 2024 05:22:38 +0000
Message-ID: <339117.c2335049018@nixpkgs.nixlore.dev>
In-Reply-To: <339117@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#issuecomment-2335049018
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if they could be handled more gracefully (e.g. without string substitutions or if-blocks). Still, I wonder if it worth it to craft a generic global Bash helper function (like `appendToVar`) for such a specific use case.

Yeah, I see no need to do so at the present juncture; it's likely that these two derivations could get golfed into something neater, in fact I'm certain of it, but no need to make the perfect be the enemy of this quite good PR.
