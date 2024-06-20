From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 2.0.4 -> 2.0.6
Date: Thu, 20 Jun 2024 05:28:56 +0000
Message-ID: <321092.c2179844291@nixpkgs.nixlore.dev>
In-Reply-To: <321092@nixpkgs.nixlore.dev>
References: <321092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321092#issuecomment-2179844291
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This bit from the release notes is odd…
> 
> > NOTE: If your program uses threads (--threads:on became the default in the 2.0.x line) please also use the -d:useMalloc switch. This problem will be fixed in a future release, sorry for the inconvenience.

Yeah, that is a bit worrying.
