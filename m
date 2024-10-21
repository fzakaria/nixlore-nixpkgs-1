From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Mon, 21 Oct 2024 13:26:28 +0000
Message-ID: <350003.c2426682192@nixpkgs.nixlore.dev>
In-Reply-To: <350003@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#issuecomment-2426682192
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like there are upstream commits to support Python 3.11 and 3.12. It’d be nice if we could use them given how far behind the release is. Possible options include `fetchpatch2`ing the upstream commits, if they’ll apply cleanly, or potentially bumping to the current Git HEAD.

Looks like by including an intermediate patch they might apply cleanly. I'll update the PR.
