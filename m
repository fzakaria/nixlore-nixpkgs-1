From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Thu, 05 Dec 2024 17:16:16 +0000
Message-ID: <355973.c2520959959@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2520959959
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, let's see the uptake over the next couple of months. I expect contributors to gravitate to the `tag` parameter. It avoids nasty-looking addition and removal of `refs/tags` prefix. It's nicely declarative. So if it's well-taken-up, then, well, a tree-wide change makes a lot of sense.
