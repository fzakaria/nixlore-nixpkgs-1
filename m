From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 19.0.1 -> 20.0.0
Date: Mon, 12 May 2025 18:28:50 +0000
Message-ID: <404894.c2873594660@nixpkgs.nixlore.dev>
In-Reply-To: <404894@nixpkgs.nixlore.dev>
References: <404894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404894#issuecomment-2873594660
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to note that at the time this PR was created we had already reached the "Restrict all breaking changes" phase of the NixOS 25.05 release (which is fine since it's a PR).
Given that the 20.0.0 release is by definition a breaking change because upstream follows SemVer this could've targeted staging instead, and get merged within the past five days since staging is unrestricted since, and a potential backport would then have the ability to be handled without potentially breaking packages during the distro release cycle.
Again, opening PRs is fine, and even merging isn't that big a deal, but please be a bit more careful when *merging* 500+ rebuild PRs for major version changes during this phase.
