From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Thu, 28 Nov 2024 20:34:17 +0000
Message-ID: <351608.c2506733534@nixpkgs.nixlore.dev>
In-Reply-To: <351608@nixpkgs.nixlore.dev>
References: <351608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608#issuecomment-2506733534
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will a later rule for a sub directory "take away" your code owner for the top-level?

Indeed, [that's the case](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners#codeowners-syntax):

> If you want to match two or more code owners with the same pattern, all the code owners must be on the same line. If the code owners are not on the same line, the pattern matches only the last mentioned code owner.

Not a problem though :slightly_smiling_face:
