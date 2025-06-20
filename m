From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Fri, 20 Jun 2025 14:24:22 +0000
Message-ID: <414847.c2991826595@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-2991826595
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I'd be happy to approve with:
- The version update
- remove redundant string append
- remove with lib
- All the `meta` changes
- `mesa_glthread=true`
- add dtomvan as maintainer

And tbf, once you're a maintainer you could just approve your own PRs anyway.

And just as a personal preference because I fall out of date with best practice and am still learning; I'd like to see justifications and references for refactors. If I can see why a change is made, I can learn from it etc.

Edit: PS. I'd also love to see the server module go through as well, really good job!
