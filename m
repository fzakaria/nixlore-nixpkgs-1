From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ofborg Darwin checks are taking a really long time to run
Date: Tue, 30 Sep 2025 14:38:01 +0000
Message-ID: <413633.c3352526623@nixpkgs.nixlore.dev>
In-Reply-To: <413633@nixpkgs.nixlore.dev>
References: <413633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413633#issuecomment-3352526623
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering why ofborg always tries to run for all systems. These days we evaluate using github actions anyways, so we should know beforehand what systems the change (claims) to support by looking at `meta.platforms`.

For example, all the packages I maintain (except one) are only supported on Linux, but still my CI status suffers from the lack of darwin capacity. It would also remove a lot of contention for the darwin runners.
