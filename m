From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 06:06:21 +0000
Message-ID: <273220.r1773971304@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#pullrequestreview-1773971304
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, I believe so.
- Official maintainers are surely expected to interact with issues and pull requests.  
- People can still contribute even if not listed in `meta.maintainers` anywhere, but not having a GitHub account seems like a much more significant obstacle when doing that than not being in `meta.maintainers`.
- It's possible to create a github account unlinkable to the person, I believe.  (Well OK, GitHub.com admins could be persuaded by police to log IP addresses, most likely, etc.)

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
