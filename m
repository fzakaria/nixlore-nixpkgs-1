From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Fri, 18 Jul 2025 16:10:54 +0000
Message-ID: <419026.c3089968615@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3089968615
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understood it the solution in this PR has some issue with JCEF, but the other PR (https://github.com/NixOS/nixpkgs/pull/425529) has other issues. I see there is discussion going on and comparing it with the solution in this PR already.

There is also https://github.com/NixOS/nixpkgs/pull/426285 that is also trying to fix this issue.

@ners Could you also have a look at those PRs and compare it with your solution and maybe give your opinions as well?

In any case I think all fixes related to jetbrains-jdk should go there first and that be merged first, then we continue here IMO.

I'm unfortunately not at all experienced with Java or really understand the changes that broke the jetbrains-jdk, so I can't really give a good opinion here myself on what is the best way to deal with these issues.

As for the discontinued IDEs, I've made a new issue as a reminder (https://github.com/NixOS/nixpkgs/issues/426427), if somebody has time feel free to open a PR, otherwise I'll do it soon :tm:
