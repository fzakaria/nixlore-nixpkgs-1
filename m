From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shaka-packager: 3.2.0 -> 3.3.0
Date: Thu, 31 Oct 2024 10:09:06 +0000
Message-ID: <351014.c2449491118@nixpkgs.nixlore.dev>
In-Reply-To: <351014@nixpkgs.nixlore.dev>
References: <351014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351014#issuecomment-2449491118
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Care to elaborate and maybe we can add that elaboration to nixpkgs docs?

While not in the nixpkgs manual, it's documented [here](https://nix.dev/guides/best-practices#with-scopes).

There is also #208242 as a tracking issue for these uses (while primarily focusing on NixOS modules -- along with [several PRs from Stunkymonkey to fix the same](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+%22treewide%22+%22with+lib%22+author%3AStunkymonkey)). There are some comments discussing `with lib;` specifically for `meta`, but I couldn't find those.

> Also that should be a treewide cleanup if it becomes recommended practice.

^this. Updating the expression would be cool, but out of scope of this PR.
