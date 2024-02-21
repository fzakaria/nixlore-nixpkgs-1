From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.logs: allow overriding logs
Date: Wed, 21 Feb 2024 08:11:05 +0000
Message-ID: <290291.r1892343175@nixpkgs.nixlore.dev>
In-Reply-To: <290291@nixpkgs.nixlore.dev>
References: <290291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290291#pullrequestreview-1892343175
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change makes sense.

~~I'm however wondering if anyone really cares about the closure size since it's in the `ocamlPackages` scope so maybe we could drop the override all together. Thoughts on this @vbgl?~~

Edit: I guess @Julow cared since he added this to start with.

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
