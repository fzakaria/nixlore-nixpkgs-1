From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 24.04 -> 24.06.2
Date: Wed, 03 Jul 2024 10:30:08 +0000
Message-ID: <321290.c2205741338@nixpkgs.nixlore.dev>
In-Reply-To: <321290@nixpkgs.nixlore.dev>
References: <321290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321290#issuecomment-2205741338
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any special insight into the security issues, and reading the rest of the changelog I don't see the exact details, so I'm not sure if they warrant a backport or not.

I don't think there's intentionally breaking changes, so it's probably safe to backport though.
It might have some breaking changes for addons, but addons feel like enough of the wild west in terms of compatibility I'm not as worried about them.
