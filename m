From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 05 Mar 2025 02:13:42 +0000
Message-ID: <387072.c2699569966@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2699569966
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are other values for a package like readability, maintainability, updateability or overrideability. Disregarding anything that doesn't produce a different result as low-value is very short sighted. Fun fact: meta or passthru don't influence the output at all but eg: meta ends up on the search page so its content is valued differently.

I don't think the intent is to *disregard* these comments - rather, it's about improving the contributor's experience. If someone's first contribution is met with a ton of nitpicks around a relatively simple version bump, they won't leave with a very positive impression. Future PRs can always be created for these nitpicks- but rather than dumping all of these jobs on the contributor, we can automate these processes and create a better feedback loop between contributors and committers, that makes the contributor more likely to return in the future.
