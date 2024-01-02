From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.echo: 0.62 -> 0.63, nginxModules.lua: 0.10.22 -> 0.10.26
Date: Tue, 02 Jan 2024 21:44:37 +0000
Message-ID: <277450.c1874603953@nixpkgs.nixlore.dev>
In-Reply-To: <277450@nixpkgs.nixlore.dev>
References: <277450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277450#issuecomment-1874603953
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for clarifying, I think I get it.

Your expectation of a maintainer is that they don't just bump versions, even if those are minor, but also look at the project's release notes. The idea is that this could catch errors that aren't necessarily caught at build time. If the link to the release notes is not attached to the commit, it puts more burden on the reviewer.

Regarding the PR, isn't the PR title sufficient in this case? It seems like the description would be redundant. I'm not personally convinced that even the big checklist is very useful, so I tend to skip all of this.
