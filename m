From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `meta.position` specification is not overridable via `<pkg>.overrideAttrs` overriding
Date: Mon, 30 Mar 2026 19:14:04 +0000
Message-ID: <295907.c4157514921@nixpkgs.nixlore.dev>
In-Reply-To: <295907@nixpkgs.nixlore.dev>
References: <295907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295907#issuecomment-4157514921
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And the attr pos of `meta.maintainers` may be a better default value of `pos`?

That would require a massive refactor as packages now rely on the current behavior. Also, a fair number of packages don't have a maintainer, but nearly all should have a description.
