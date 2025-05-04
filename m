From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apt-repo: disable tests due to network requirement
Date: Sun, 04 May 2025 17:28:28 +0000
Message-ID: <404016.c2849328295@nixpkgs.nixlore.dev>
In-Reply-To: <404016@nixpkgs.nixlore.dev>
References: <404016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404016#issuecomment-2849328295
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know why these tests fail? By chance, do these failures indicate some legit issues?

I had the same misgivings when I was working on this. I'm going to mark it as draft and ping the person who added it.

@nbraud this is broken in Hydra due to failing tests. The first failing test is urllib reporting a badly formed URL, the other two are a failure to find specific items in a sample package. I suspect they are related. What would you like to do?
