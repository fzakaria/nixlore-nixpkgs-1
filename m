From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: re-use most from tailscale package
Date: Mon, 08 Jul 2024 12:05:45 +0000
Message-ID: <324555.r2163100935@nixpkgs.nixlore.dev>
In-Reply-To: <324555@nixpkgs.nixlore.dev>
References: <324555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324555#pullrequestreview-2163100935
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It was originally split, as one of the maintainers said that is was an independent piece of software and only in the monorepo for historical reasons. 

But seeing that it's still there and tailscale, the main package, has very regular releases while tailscale-nginx-auth didn't have any changes for about a year, I think it makes sense to lower the maintenance burden here.

Reviewed-by: phaer <phaer@users.noreply.github.com>
