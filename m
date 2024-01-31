From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] glibc: 2.38-27 -> 2.38-44
Date: Wed, 31 Jan 2024 17:43:33 +0000
Message-ID: <285308.c1919601049@nixpkgs.nixlore.dev>
In-Reply-To: <285308@nixpkgs.nixlore.dev>
References: <285308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285308#issuecomment-1919601049
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's intentional.

> This is intentionally based on top of the release branch and not staging, so that users can point to this branch without taking in any other staging changes if they wish to rebuild locally.

The extra commits are because staging-23.11 is behind release-23.11.
