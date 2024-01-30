From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 23:12:30 +0000
Message-ID: <268559.c1918070664@nixpkgs.nixlore.dev>
In-Reply-To: <268559@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#issuecomment-1918070664
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The formatting seems like a _decrease_ in quality of the package and is not something that I think should generally be done to packages that you update or otherwise change. However, I won't block on this.

I feel the same way. I'm generally not a fan of nixfmt. But often, when I fixup a commit, I accidentally leave behind an extra whitespace line (or similar) that leads to further delays. That's why I'd prefer to stick to whatever formatting tool is recommended here, even if it decreases the quality.
