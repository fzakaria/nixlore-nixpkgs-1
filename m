From: "P-AS" <P-AS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: srb2-legacy
Date: Wed, 12 Mar 2025 15:13:29 +0000
Message-ID: <383183.c2718227726@nixpkgs.nixlore.dev>
In-Reply-To: <383183@nixpkgs.nixlore.dev>
References: <383183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383183#issuecomment-2718227726
X-GitHub-Login: P-AS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do people not like 2.2 and want to keep 2.1 updated?

> in a nutshell: 2.2 was so drastically different that it's more different than doom 1 was compared to doom 2, and with those changes came some controversy that some people just didn't really like, so legacy started by continuing 2.1's development under a different team.

That is not the case. srb2-legacy wasn't started in response to 2.2. Rather, it is simply a project to preserve 2.1. I originally wanted a way to play 2.1 on Linux alongside 2.2 without having to manually patch it (or using old distros/wine), and it eventually grew to what it is today. In fact, I played the 2.2 version first and only tried 2.1 afterwards. I think the gameplay of 2.1 can stand on its own, but 2.2's is superior. 

> we seem to already have `srb2` packaged, what would be the reason to also package this fork?

I'll leave whether or not it's unique enough up for debate, but if you already have a `srb2` package, creating a `srb2-legacy` package is trivial.
