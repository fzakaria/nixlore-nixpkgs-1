From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: don't create dangling symlink
Date: Sat, 08 Feb 2025 19:16:28 +0000
Message-ID: <380404.c2645909130@nixpkgs.nixlore.dev>
In-Reply-To: <380404@nixpkgs.nixlore.dev>
References: <380404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380404#issuecomment-2645909130
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > as well as the failures for `giac`, but I see you already have a PR open for those.
> 
> Maybe it'd be better to put the fix from #380425 here?

giac is downstream of maxima and has different maintainers. I thought submitting a separate PR would make getting approvals easier.

@wolfgangwalther The GAP PR is #380430.
