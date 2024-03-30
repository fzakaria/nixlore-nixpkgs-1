From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{12,13}Packages.pg_safeupdate: 1.5 -> 1.4
Date: Sat, 30 Mar 2024 12:26:30 +0000
Message-ID: <299136.c2028035974@nixpkgs.nixlore.dev>
In-Reply-To: <299136@nixpkgs.nixlore.dev>
References: <299136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299136#issuecomment-2028035974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A general guideline would be:
> - It's fine to introduce a new extension only supporting some of the PG versions.
> - It's not fine to remove an extension via update + marking broken.
>
> [...]
> Let's discuss the general approach how to deal with this first, before I fix that, too.

@thoughtpolice @danbst @globin @marsam @ivan @ma27
