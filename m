From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 10:46:24 +0000
Message-ID: <415695.c2962186429@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962186429
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add a meta.attribute, ie. `meta.securityCritical = true`, packages with this attribute will be prioritised and updated more often by [@r-ryantm](https://github.com/r-ryantm). A proposed script run interval is 24 hours.

Would something like this potentially enable non-committer maintainer teams for browsers? (independently of a generic "browsers-maintainers" team)

Instead of more frequent intervals, it could also just be a way to manually trigger r-ryantm for a specific package immediately.
