From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #389509 to release 24.11
Date: Sat, 22 Mar 2025 17:35:30 +0000
Message-ID: <389756.c2745379906@nixpkgs.nixlore.dev>
In-Reply-To: <389756@nixpkgs.nixlore.dev>
References: <389756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389756#issuecomment-2745379906
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But again the only real solution to this recurring problem would be to separate the update/addition logic for plugins.

Of course.

> how often and how many IDE's that would need to be kept track of, would most likely turn into a massive hassle, and cause many problems down the road.

Most of the time this would just need a label to automatically backport a PR (+ another review of course and merge of course). I needed to catch up bit when I started, so I currently do this manually.

> I primarily say this because not everyone who uses jetbrains IDEs wants to always be updating to latest release of said IDE

Some updates since the 24.11 branch-off were backported, so there is a bit of a gap here. I do believe, updates of the IDEs should be backported. This follows the principle many other GUI applications follow (think browsers, messaging apps and so on).

> the community is kinda stagnant in that sense

If one wanted to have an older version, your proposed solution to use an older version of nixpkgs for these is absolutely possible. But I am eager to hear argumentation against my opinion. I certainly miss some points in my perspective.
