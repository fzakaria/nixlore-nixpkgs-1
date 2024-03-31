From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{12,13}Packages.pg_safeupdate: 1.5 -> 1.4
Date: Sun, 31 Mar 2024 17:37:34 +0000
Message-ID: <299136.c2028836934@nixpkgs.nixlore.dev>
In-Reply-To: <299136@nixpkgs.nixlore.dev>
References: <299136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299136#issuecomment-2028836934
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A general guideline on how to deal with this situation would help me as a user depending on those packages. On the other side of the spectrum to ensure that... would be to add myself as a maintainer for the two extensions we depend on with PostgREST. This doesn't need any guidelines, but I should be notified in advance for such a change. Added commits to do just that. In this case, we also don't need to look at timescaledb now, because I don't need it.

This also has the advantage that the pg_safeupdate now has a maintainer, which it didn't have before ;).

I'm happy to go forward with this minimal approach.

@Ma27 if you happen to find a minute or two, could you look into the actual changes and merge? Those should be pretty straightforward. At least if you agree to keep v1.4 for PG12/13.
