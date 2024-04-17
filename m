From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: 0.8.11 -> 0.8.12
Date: Wed, 17 Apr 2024 14:29:31 +0000
Message-ID: <304750.c2061399864@nixpkgs.nixlore.dev>
In-Reply-To: <304750@nixpkgs.nixlore.dev>
References: <304750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304750#issuecomment-2061399864
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change seems fine, upstream hasn't changed the lockfile in between the releases, so I suppose npmDepsHash stays the same. borgo seems to be broken on x86_64-darwin for some unrelated reason; saw this error on some other PRs
