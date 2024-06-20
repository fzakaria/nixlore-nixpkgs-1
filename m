From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Thu, 20 Jun 2024 17:55:07 +0000
Message-ID: <313982.c2181235552@nixpkgs.nixlore.dev>
In-Reply-To: <313982@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2181235552
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, nodejs/node@14863e80584e579fd48c55f6373878c821c7ff7e seems to be the fix for this, so it must have been an unfortunate timing coincidence with the merging of this PR.
