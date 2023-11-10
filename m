From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: unstable-2023-10-04 -> unstable-2023-11-13
Date: Fri, 10 Nov 2023 16:33:16 +0000
Message-ID: <266539.r1725158875@nixpkgs.nixlore.dev>
In-Reply-To: <266539@nixpkgs.nixlore.dev>
References: <266539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266539#pullrequestreview-1725158875
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't set `repo = pname;`.  It adds indirection, which reduces cognitive overhead when reading, but isn't going to ever safe us any work.  It was fine as it was.
