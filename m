From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh: 0.35.0 -> 0.36.0
Date: Mon, 08 Jan 2024 09:13:33 +0000
Message-ID: <275037.c1880621600@nixpkgs.nixlore.dev>
In-Reply-To: <275037@nixpkgs.nixlore.dev>
References: <275037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275037#issuecomment-1880621600
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see in Phosh 0.34 and 0.35, Phoc >= 0.33 is a dependency. We only have 0.31. As of https://github.com/NixOS/nixpkgs/pull/258588 , we should get auto PRs to keep phoc up to date. Let's wait until we upgrade phoc 0.33 and see if that works.

Hopefully we can do the upgrades in separate, but we might end up needing a single PR that upgrades both.
