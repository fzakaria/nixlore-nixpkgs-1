From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm: add top-level attribute
Date: Thu, 06 Jun 2024 11:49:00 +0000
Message-ID: <306796.c2152190192@nixpkgs.nixlore.dev>
In-Reply-To: <306796@nixpkgs.nixlore.dev>
References: <306796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306796#issuecomment-2152190192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because the `authentik` package is added after Marsam made the PR that this one is based on. (so back then it wasn't yet a problem). The `authentik` package takes the `npm` package from the nodejs package set, which does no longer exist with the change from this PR.

We can just swap that, too.

But I think this PR is unecessary. nodejs itself already contains npm and we can just use that.
