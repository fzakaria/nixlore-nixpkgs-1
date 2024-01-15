From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gpgme: fix build
Date: Mon, 15 Jan 2024 16:31:32 +0000
Message-ID: <281135.c1892480174@nixpkgs.nixlore.dev>
In-Reply-To: <281135@nixpkgs.nixlore.dev>
References: <281135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281135#issuecomment-1892480174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see a way we can use `fetchpatch`?

I had that initially but I don't think https://dev.gnupg.org/D545?download=true is stable and I am not sure if the link it redirects to (https://files.gnupg.net/file/data/rbaxpebkyfbchg73llt2/PHID-FILE-bmkoy3pj2jjjwf7w6l54/D545.diff) is stable and permanent.
