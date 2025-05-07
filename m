From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: 13.20 -> 13.21, 14.17 -> 14.18, 15.12 -> 15.13, 16.8 -> 16.9, 17.4 -> 17.5
Date: Wed, 07 May 2025 18:24:59 +0000
Message-ID: <404572.c2859794829@nixpkgs.nixlore.dev>
In-Reply-To: <404572@nixpkgs.nixlore.dev>
References: <404572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404572#issuecomment-2859794829
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new minor releases have been "stamped", but not tagged, yet.

Tagged now and adjusted. All tests were good.

> Tested compilation of all packages that depend on this change using

Did that, no relevant breakage. nixpkgs-review didn't finish, because some packages time out with valkey tests or so - not related here.

> > Package: added 0, removed 0, changed 759, Rebuild: linux 758, darwin 635
> 
> Now, the question is whether that's good enough for master, or whether we should do #389938. This would reduce it by ~ 180 rebuilds, but I'm not sure whether it's worth the additional complexity.

@vcunat WDYT?
