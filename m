From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: don't create dangling symlink
Date: Sat, 08 Feb 2025 19:15:35 +0000
Message-ID: <380404.c2645908854@nixpkgs.nixlore.dev>
In-Reply-To: <380404@nixpkgs.nixlore.dev>
References: <380404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380404#issuecomment-2645908854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it'd be better to put the fix from #380425 here?

I think it's fine. They just happen to be dependencies of the same package, that's why those failures show up here. `maxima` seems to build alright with this change.
